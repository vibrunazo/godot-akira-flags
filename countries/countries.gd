extends Object

class_name Countries

## list of all country ids
static var ids = [
	'algeria',
	'angola',
	'argentina',
	'australia',
	'austria',
	'belgium',
	'bolivia',
	'brazil',
	'cameroon',
	'canada',
	'capeverde',
	'chile',
	'china',
	'colombia',
	'costarica',
	'croatia',
	'cuba',
	'czechia',
	'denmark',
	'dominican_republic',
	'ecuador',
	'egypt',
	'england',
	'finland',
	'france',
	'germany',
	'greece',
	'guyana',
	'hungary',
	'iceland',
	'india',
	'indonesia',
	'iran',
	'iraq',
	'ireland',
	'israel',
	'italy',
	'jamaica',
	'japan',
	'kenya',
	'kiribati',
	'lebanon',
	'malaysia',
	'mexico',
	'morocco',
	'mozambique',
	'netherlands',
	'newzeland',
	'nigeria',
	'northkorea',
	'norway',
	'panama',
	'paraguay',
	'peru',
	'philippines',
	'poland',
	'portugal',
	'qatar',
	'russia',
	'saudiarabia',
	'scotland',
	'senegal',
	'singapore',
	'somalia',
	'southafrica',
	'southkorea',
	'spain',
	'suriname',
	'sweden',
	'switzerland',
	'thailand',
	'tunisia',
	'turkey',
	'uk',
	'ukraine',
	'uruguay',
	'us',
	'venezuela',
	'vietnam',
	'wales',
]

static var numbers: Array[String] = [
	"res://games/ballgame/audio/numbers/zero.ogg",
	"res://games/ballgame/audio/numbers/one.ogg",
	"res://games/ballgame/audio/numbers/two.ogg",
	"res://games/ballgame/audio/numbers/three.ogg",
	"res://games/ballgame/audio/numbers/four.ogg",
	"res://games/ballgame/audio/numbers/five.ogg",
	"res://games/ballgame/audio/numbers/six.ogg",
	"res://games/ballgame/audio/numbers/seven.ogg",
	"res://games/ballgame/audio/numbers/eigth.ogg",
	"res://games/ballgame/audio/numbers/nine.ogg",
	
]

## Returns the Texture2D for the flag of a given country id. Null if not found.
static func get_flag(id: String) -> Texture2D:
	if not ids.has(id): return null
	var path: String = "res://countries/flags/%s.png" % id
	var tex: Texture2D = load(path)
	return tex
	
## Returns the AudioStream for the spoken audio of the name of a given country id. Null if not found.
static func get_audio(id: String) -> AudioStream:
	if not ids.has(id): return null
	var path: String = "res://countries/audio/%s.ogg" % id
	var res: AudioStream = load(path)
	return res

## Returns the CountryData resource for a given country id
static func get_data(id: String) -> CountryData:
	if not ids.has(id): return null
	var path: String = "res://countries/res/%s.tres" % id
	var res: CountryData = load(path)
	return res

## Returns the pronoun used to refer to the country of given id.
static func get_pronoun(id: String) -> CountryData.PRONOUN:
	if not ids.has(id): return CountryData.PRONOUN.MALE
	var path: String = "res://countries/res/%s.tres" % id
	var res: CountryData = load(path) as CountryData
	return res.pronoun

## Returns the AudioStream for the spoken audio of the PRONOUN of a given country id. Null if not found.
static func get_pronoun_audio(id: String) -> AudioStream:
	if not ids.has(id): return null
	var pronoun: CountryData.PRONOUN = get_pronoun(id)
	var path: String = "res://games/ballgame/audio/do.ogg"
	match pronoun:
		CountryData.PRONOUN.FEMALE:
			path = "res://games/ballgame/audio/da.ogg"
		CountryData.PRONOUN.MALE_PLURAL:
			path = "res://games/ballgame/audio/dos.ogg"
		CountryData.PRONOUN.FEMALE_PLURAL:
			path = "res://games/ballgame/audio/das.ogg"
		CountryData.PRONOUN.NONE:
			path = "res://games/ballgame/audio/de.ogg"
	var res: AudioStream = load(path)
	return res


## Returns the AudioStream given number. Null if not found
static func get_number_audio(number: int) -> AudioStream:
	if number < 0 or number >= numbers.size(): return null
	var path: String = numbers[number]
	var res: AudioStream = load(path)
	return res
