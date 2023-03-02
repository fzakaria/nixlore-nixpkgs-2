From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] home-assistant: 2023.2.5 -> 2023.3.0
Date: Thu, 02 Mar 2023 10:55:20 +0000
Message-ID: <219095.c1451675442@nixpkgs.nixlore.dev>
In-Reply-To: <219095@nixpkgs.nixlore.dev>
References: <219095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219095#issuecomment-1451675442
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219095` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  14 packages failed to build:

- home-assistant-component-tests.airnow
- home-assistant-component-tests.modbus
- home-assistant-component-tests.otbr
- home-assistant-component-tests.vulcan
- home-assistant-component-tests.websocket_api
- python310Packages.vulcan-api
- python311Packages.home-assistant-chip-core
- python311Packages.homeassistant-stubs
- python311Packages.nibe
- python311Packages.python-matter-server
- python311Packages.syrupy
- python311Packages.textual
- python311Packages.vulcan-api
- rich-cli

  809 packages built:

- calibre
- cinnamon.warpinator
- cura
- dpt-rp1-py
- esphome
- expliot
- gnomecast
- hassil (python310Packages.hassil)
- home-assistant
- home-assistant-cli
- home-assistant-component-tests.abode
- home-assistant-component-tests.accuweather
- home-assistant-component-tests.acmeda
- home-assistant-component-tests.adax
- home-assistant-component-tests.adguard
- home-assistant-component-tests.advantage_air
- home-assistant-component-tests.aemet
- home-assistant-component-tests.agent_dvr
- home-assistant-component-tests.air_quality
- home-assistant-component-tests.airly
- home-assistant-component-tests.airq
- home-assistant-component-tests.airthings
- home-assistant-component-tests.airthings_ble
- home-assistant-component-tests.airtouch4
- home-assistant-component-tests.airvisual
- home-assistant-component-tests.airvisual_pro
- home-assistant-component-tests.airzone
- home-assistant-component-tests.aladdin_connect
- home-assistant-component-tests.alarm_control_panel
- home-assistant-component-tests.alarmdecoder
- home-assistant-component-tests.alert
- home-assistant-component-tests.alexa
- home-assistant-component-tests.amberelectric
- home-assistant-component-tests.ambiclimate
- home-assistant-component-tests.ambient_station
- home-assistant-component-tests.analytics
- home-assistant-component-tests.android_ip_webcam
- home-assistant-component-tests.androidtv
- home-assistant-component-tests.apache_kafka
- home-assistant-component-tests.apcupsd
- home-assistant-component-tests.api
- home-assistant-component-tests.apple_tv
- home-assistant-component-tests.application_credentials
- home-assistant-component-tests.apprise
- home-assistant-component-tests.aprs
- home-assistant-component-tests.aranet
- home-assistant-component-tests.arcam_fmj
- home-assistant-component-tests.aseko_pool_live
- home-assistant-component-tests.asuswrt
- home-assistant-component-tests.atag
- home-assistant-component-tests.august
- home-assistant-component-tests.aurora
- home-assistant-component-tests.aurora_abb_powerone
- home-assistant-component-tests.aussie_broadband
- home-assistant-component-tests.auth
- home-assistant-component-tests.automation
- home-assistant-component-tests.awair
- home-assistant-component-tests.aws
- home-assistant-component-tests.axis
- home-assistant-component-tests.azure_devops
- home-assistant-component-tests.azure_event_hub
- home-assistant-component-tests.backup
- home-assistant-component-tests.balboa
- home-assistant-component-tests.bayesian
- home-assistant-component-tests.binary_sensor
- home-assistant-component-tests.blackbird
- home-assistant-component-tests.blebox
- home-assistant-component-tests.blink
- home-assistant-component-tests.bluemaestro
- home-assistant-component-tests.blueprint
- home-assistant-component-tests.bluetooth
- home-assistant-component-tests.bluetooth_adapters
- home-assistant-component-tests.bluetooth_le_tracker
- home-assistant-component-tests.bmw_connected_drive
- home-assistant-component-tests.bond
- home-assistant-component-tests.bosch_shc
- home-assistant-component-tests.braviatv
- home-assistant-component-tests.broadlink
- home-assistant-component-tests.brother
- home-assistant-component-tests.brunt
- home-assistant-component-tests.bsblan
- home-assistant-component-tests.bthome
- home-assistant-component-tests.buienradar
- home-assistant-component-tests.button
- home-assistant-component-tests.caldav
- home-assistant-component-tests.calendar
- home-assistant-component-tests.camera
- home-assistant-component-tests.canary
- home-assistant-component-tests.cast
- home-assistant-component-tests.cert_expiry
- home-assistant-component-tests.clicksend_tts
- home-assistant-component-tests.climate
- home-assistant-component-tests.cloud
- home-assistant-component-tests.cloudflare
- home-assistant-component-tests.co2signal
- home-assistant-component-tests.color_extractor
- home-assistant-component-tests.comfoconnect
- home-assistant-component-tests.command_line
- home-assistant-component-tests.compensation
- home-assistant-component-tests.config
- home-assistant-component-tests.configurator
- home-assistant-component-tests.control4
- home-assistant-component-tests.conversation
- home-assistant-component-tests.coolmaster
- home-assistant-component-tests.coronavirus
- home-assistant-component-tests.counter
- home-assistant-component-tests.cover
- home-assistant-component-tests.cpuspeed
- home-assistant-component-tests.crownstone
- home-assistant-component-tests.daikin
- home-assistant-component-tests.darksky
- home-assistant-component-tests.datadog
- home-assistant-component-tests.debugpy
- home-assistant-component-tests.deconz
- home-assistant-component-tests.default_config
- home-assistant-component-tests.deluge
- home-assistant-component-tests.demo
- home-assistant-component-tests.denonavr
- home-assistant-component-tests.derivative
- home-assistant-component-tests.device_automation
- home-assistant-component-tests.device_sun_light_trigger
- home-assistant-component-tests.device_tracker
- home-assistant-component-tests.devolo_home_control
- home-assistant-component-tests.devolo_home_network
- home-assistant-component-tests.dexcom
- home-assistant-component-tests.dhcp
- home-assistant-component-tests.diagnostics
- home-assistant-component-tests.dialogflow
- home-assistant-component-tests.directv
- home-assistant-component-tests.discord
- home-assistant-component-tests.discovery
- home-assistant-component-tests.dlna_dmr
- home-assistant-component-tests.dlna_dms
- home-assistant-component-tests.dnsip
- home-assistant-component-tests.doorbird
- home-assistant-component-tests.dsmr
- home-assistant-component-tests.dsmr_reader
- home-assistant-component-tests.dte_energy_bridge
- home-assistant-component-tests.duckdns
- home-assistant-component-tests.dunehd
- home-assistant-component-tests.dynalite
- home-assistant-component-tests.eafm
- home-assistant-component-tests.ecobee
- home-assistant-component-tests.econet
- home-assistant-component-tests.ecowitt
- home-assistant-component-tests.efergy
- home-assistant-component-tests.eight_sleep
- home-assistant-component-tests.elgato
- home-assistant-component-tests.elkm1
- home-assistant-component-tests.elmax
- home-assistant-component-tests.emonitor
- home-assistant-component-tests.emulated_hue
- home-assistant-component-tests.emulated_kasa
- home-assistant-component-tests.emulated_roku
- home-assistant-component-tests.energy
- home-assistant-component-tests.enocean
- home-assistant-component-tests.enphase_envoy
- home-assistant-component-tests.environment_canada
- home-assistant-component-tests.epson
- home-assistant-component-tests.escea
- home-assistant-component-tests.esphome
- home-assistant-component-tests.everlights
- home-assistant-component-tests.evil_genius_labs
- home-assistant-component-tests.ezviz
- home-assistant-component-tests.faa_delays
- home-assistant-component-tests.facebook
- home-assistant-component-tests.facebox
- home-assistant-component-tests.fail2ban
- home-assistant-component-tests.fan
- home-assistant-component-tests.feedreader
- home-assistant-component-tests.ffmpeg
- home-assistant-component-tests.fibaro
- home-assistant-component-tests.fido
- home-assistant-component-tests.file
- home-assistant-component-tests.file_upload
- home-assistant-component-tests.filesize
- home-assistant-component-tests.filter
- home-assistant-component-tests.fireservicerota
- home-assistant-component-tests.firmata
- home-assistant-component-tests.fivem
- home-assistant-component-tests.fjaraskupan
- home-assistant-component-tests.flic
- home-assistant-component-tests.flick_electric
- home-assistant-component-tests.flipr
- home-assistant-component-tests.flo
- home-assistant-component-tests.flume
- home-assistant-component-tests.flux
- home-assistant-component-tests.flux_led
- home-assistant-component-tests.folder
- home-assistant-component-tests.folder_watcher
- home-assistant-component-tests.foobot
- home-assistant-component-tests.forecast_solar
- home-assistant-component-tests.foscam
- home-assistant-component-tests.freebox
- home-assistant-component-tests.freedns
- home-assistant-component-tests.freedompro
- home-assistant-component-tests.fritz
- home-assistant-component-tests.fritzbox
- home-assistant-component-tests.fritzbox_callmonitor
- home-assistant-component-tests.fronius
- home-assistant-component-tests.frontend
- home-assistant-component-tests.fully_kiosk
- home-assistant-component-tests.garages_amsterdam
- home-assistant-component-tests.gdacs
- home-assistant-component-tests.generic
- home-assistant-component-tests.generic_hygrostat
- home-assistant-component-tests.generic_thermostat
- home-assistant-component-tests.geo_json_events
- home-assistant-component-tests.geo_location
- home-assistant-component-tests.geo_rss_events
- home-assistant-component-tests.geocaching
- home-assistant-component-tests.geofency
- home-assistant-component-tests.geonetnz_quakes
- home-assistant-component-tests.geonetnz_volcano
- home-assistant-component-tests.gios
- home-assistant-component-tests.github
- home-assistant-component-tests.glances
- home-assistant-component-tests.goalzero
- home-assistant-component-tests.gogogate2
- home-assistant-component-tests.goodwe
- home-assistant-component-tests.google
- home-assistant-component-tests.google_assistant
- home-assistant-component-tests.google_assistant_sdk
- home-assistant-component-tests.google_domains
- home-assistant-component-tests.google_mail
- home-assistant-component-tests.google_pubsub
- home-assistant-component-tests.google_sheets
- home-assistant-component-tests.google_translate
- home-assistant-component-tests.google_travel_time
- home-assistant-component-tests.google_wifi
- home-assistant-component-tests.govee_ble
- home-assistant-component-tests.gpslogger
- home-assistant-component-tests.graphite
- home-assistant-component-tests.gree
- home-assistant-component-tests.greeneye_monitor
- home-assistant-component-tests.group
- home-assistant-component-tests.growatt_server
- home-assistant-component-tests.guardian
- home-assistant-component-tests.habitica
- home-assistant-component-tests.hardkernel
- home-assistant-component-tests.hardware
- home-assistant-component-tests.harmony
- home-assistant-component-tests.hassio
- home-assistant-component-tests.hddtemp
- home-assistant-component-tests.hdmi_cec
- home-assistant-component-tests.heos
- home-assistant-component-tests.here_travel_time
- home-assistant-component-tests.hisense_aehw4a1
- home-assistant-component-tests.history
- home-assistant-component-tests.history_stats
- home-assistant-component-tests.hive
- home-assistant-component-tests.hlk_sw16
- home-assistant-component-tests.home_connect
- home-assistant-component-tests.home_plus_control
- home-assistant-component-tests.homeassistant
- home-assistant-component-tests.homeassistant_alerts
- home-assistant-component-tests.homeassistant_hardware
- home-assistant-component-tests.homeassistant_sky_connect
- home-assistant-component-tests.homeassistant_yellow
- home-assistant-component-tests.homekit
- home-assistant-component-tests.homekit_controller
- home-assistant-component-tests.homematic
- home-assistant-component-tests.homematicip_cloud
- home-assistant-component-tests.homewizard
- home-assistant-component-tests.honeywell
- home-assistant-component-tests.html5
- home-assistant-component-tests.http
- home-assistant-component-tests.huawei_lte
- home-assistant-component-tests.hue
- home-assistant-component-tests.huisbaasje
- home-assistant-component-tests.humidifier
- home-assistant-component-tests.hunterdouglas_powerview
- home-assistant-component-tests.hvv_departures
- home-assistant-component-tests.hyperion
- home-assistant-component-tests.ialarm
- home-assistant-component-tests.iaqualink
- home-assistant-component-tests.ibeacon
- home-assistant-component-tests.icloud
- home-assistant-component-tests.ifttt
- home-assistant-component-tests.ign_sismologia
- home-assistant-component-tests.image_processing
- home-assistant-component-tests.image_upload
- home-assistant-component-tests.imap
- home-assistant-component-tests.imap_email_content
- home-assistant-component-tests.influxdb
- home-assistant-component-tests.inkbird
- home-assistant-component-tests.input_boolean
- home-assistant-component-tests.input_button
- home-assistant-component-tests.input_datetime
- home-assistant-component-tests.input_number
- home-assistant-component-tests.input_select
- home-assistant-component-tests.input_text
- home-assistant-component-tests.insteon
- home-assistant-component-tests.integration
- home-assistant-component-tests.intellifire
- home-assistant-component-tests.intent
- home-assistant-component-tests.intent_script
- home-assistant-component-tests.ios
- home-assistant-component-tests.iotawatt
- home-assistant-component-tests.ipma
- home-assistant-component-tests.ipp
- home-assistant-component-tests.iqvia
- home-assistant-component-tests.islamic_prayer_times
- home-assistant-component-tests.isy994
- home-assistant-component-tests.izone
- home-assistant-component-tests.jellyfin
- home-assistant-component-tests.jewish_calendar
- home-assistant-component-tests.juicenet
- home-assistant-component-tests.justnimbus
- home-assistant-component-tests.kaleidescape
- home-assistant-component-tests.keenetic_ndms2
- home-assistant-component-tests.kegtron
- home-assistant-component-tests.keymitt_ble
- home-assistant-component-tests.kira
- home-assistant-component-tests.kitchen_sink
- home-assistant-component-tests.kmtronic
- home-assistant-component-tests.knx
- home-assistant-component-tests.kodi
- home-assistant-component-tests.konnected
- home-assistant-component-tests.kostal_plenticore
- home-assistant-component-tests.kraken
- home-assistant-component-tests.kulersky
- home-assistant-component-tests.lametric
- home-assistant-component-tests.landisgyr_heat_meter
- home-assistant-component-tests.lastfm
- home-assistant-component-tests.launch_library
- home-assistant-component-tests.laundrify
- home-assistant-component-tests.lcn
- home-assistant-component-tests.led_ble
- home-assistant-component-tests.lg_soundbar
- home-assistant-component-tests.lidarr
- home-assistant-component-tests.life360
- home-assistant-component-tests.lifx
- home-assistant-component-tests.light
- home-assistant-component-tests.litterrobot
- home-assistant-component-tests.livisi
- home-assistant-component-tests.local_calendar
- home-assistant-component-tests.local_file
- home-assistant-component-tests.local_ip
- home-assistant-component-tests.locative
- home-assistant-component-tests.lock
- home-assistant-component-tests.logbook
- home-assistant-component-tests.logentries
- home-assistant-component-tests.logger
- home-assistant-component-tests.logi_circle
- home-assistant-component-tests.london_air
- home-assistant-component-tests.lookin
- home-assistant-component-tests.lovelace
- home-assistant-component-tests.luftdaten
- home-assistant-component-tests.lutron_caseta
- home-assistant-component-tests.lyric
- home-assistant-component-tests.mailbox
- home-assistant-component-tests.mailgun
- home-assistant-component-tests.manual
- home-assistant-component-tests.manual_mqtt
- home-assistant-component-tests.matter
- home-assistant-component-tests.maxcube
- home-assistant-component-tests.mazda
- home-assistant-component-tests.meater
- home-assistant-component-tests.media_player
- home-assistant-component-tests.media_source
- home-assistant-component-tests.melcloud
- home-assistant-component-tests.meraki
- home-assistant-component-tests.met
- home-assistant-component-tests.met_eireann
- home-assistant-component-tests.meteo_france
- home-assistant-component-tests.meteoclimatic
- home-assistant-component-tests.metoffice
- home-assistant-component-tests.microsoft_face
- home-assistant-component-tests.microsoft_face_detect
- home-assistant-component-tests.microsoft_face_identify
- home-assistant-component-tests.mikrotik
- home-assistant-component-tests.mill
- home-assistant-component-tests.min_max
- home-assistant-component-tests.minecraft_server
- home-assistant-component-tests.minio
- home-assistant-component-tests.mjpeg
- home-assistant-component-tests.moat
- home-assistant-component-tests.mobile_app
- home-assistant-component-tests.modem_callerid
- home-assistant-component-tests.modern_forms
- home-assistant-component-tests.mold_indicator
- home-assistant-component-tests.moon
- home-assistant-component-tests.mopeka
- home-assistant-component-tests.motion_blinds
- home-assistant-component-tests.motioneye
- home-assistant-component-tests.mqtt
- home-assistant-component-tests.mqtt_eventstream
- home-assistant-component-tests.mqtt_json
- home-assistant-component-tests.mqtt_room
- home-assistant-component-tests.mqtt_statestream
- home-assistant-component-tests.mullvad
- home-assistant-component-tests.mutesync
- home-assistant-component-tests.my
- home-assistant-component-tests.myq
- home-assistant-component-tests.mysensors
- home-assistant-component-tests.mythicbeastsdns
- home-assistant-component-tests.nam
- home-assistant-component-tests.namecheapdns
- home-assistant-component-tests.nanoleaf
- home-assistant-component-tests.neato
- home-assistant-component-tests.ness_alarm
- home-assistant-component-tests.nest
- home-assistant-component-tests.netatmo
- home-assistant-component-tests.netgear
- home-assistant-component-tests.network
- home-assistant-component-tests.nexia
- home-assistant-component-tests.nextbus
- home-assistant-component-tests.nextdns
- home-assistant-component-tests.nibe_heatpump
- home-assistant-component-tests.nightscout
- home-assistant-component-tests.nina
- home-assistant-component-tests.nmap_tracker
- home-assistant-component-tests.no_ip
- home-assistant-component-tests.nobo_hub
- home-assistant-component-tests.notify
- home-assistant-component-tests.notify_events
- home-assistant-component-tests.notion
- home-assistant-component-tests.nsw_rural_fire_service_feed
- home-assistant-component-tests.nuheat
- home-assistant-component-tests.nuki
- home-assistant-component-tests.number
- home-assistant-component-tests.nut
- home-assistant-component-tests.nws
- home-assistant-component-tests.nx584
- home-assistant-component-tests.octoprint
- home-assistant-component-tests.omnilogic
- home-assistant-component-tests.onboarding
- home-assistant-component-tests.oncue
- home-assistant-component-tests.ondilo_ico
- home-assistant-component-tests.onewire
- home-assistant-component-tests.onvif
- home-assistant-component-tests.open_meteo
- home-assistant-component-tests.openai_conversation
- home-assistant-component-tests.openalpr_cloud
- home-assistant-component-tests.openerz
- home-assistant-component-tests.openexchangerates
- home-assistant-component-tests.opengarage
- home-assistant-component-tests.openhardwaremonitor
- home-assistant-component-tests.opentherm_gw
- home-assistant-component-tests.openuv
- home-assistant-component-tests.openweathermap
- home-assistant-component-tests.opnsense
- home-assistant-component-tests.oralb
- home-assistant-component-tests.overkiz
- home-assistant-component-tests.ovo_energy
- home-assistant-component-tests.owntracks
- home-assistant-component-tests.p1_monitor
- home-assistant-component-tests.panasonic_viera
- home-assistant-component-tests.panel_custom
- home-assistant-component-tests.panel_iframe
- home-assistant-component-tests.peco
- home-assistant-component-tests.persistent_notification
- home-assistant-component-tests.person
- home-assistant-component-tests.philips_js
- home-assistant-component-tests.pi_hole
- home-assistant-component-tests.picnic
- home-assistant-component-tests.ping
- home-assistant-component-tests.plaato
- home-assistant-component-tests.plant
- home-assistant-component-tests.plex
- home-assistant-component-tests.plugwise
- home-assistant-component-tests.point
- home-assistant-component-tests.poolsense
- home-assistant-component-tests.powerwall
- home-assistant-component-tests.profiler
- home-assistant-component-tests.prometheus
- home-assistant-component-tests.prosegur
- home-assistant-component-tests.proximity
- home-assistant-component-tests.prusalink
- home-assistant-component-tests.pure_energie
- home-assistant-component-tests.purpleair
- home-assistant-component-tests.push
- home-assistant-component-tests.pushbullet
- home-assistant-component-tests.pushover
- home-assistant-component-tests.pvoutput
- home-assistant-component-tests.pvpc_hourly_pricing
- home-assistant-component-tests.python_script
- home-assistant-component-tests.qingping
- home-assistant-component-tests.qld_bushfire
- home-assistant-component-tests.qnap_qsw
- home-assistant-component-tests.qwikswitch
- home-assistant-component-tests.rachio
- home-assistant-component-tests.radarr
- home-assistant-component-tests.radio_browser
- home-assistant-component-tests.radiotherm
- home-assistant-component-tests.rainbird
- home-assistant-component-tests.rainforest_eagle
- home-assistant-component-tests.rainmachine
- home-assistant-component-tests.random
- home-assistant-component-tests.raspberry_pi
- home-assistant-component-tests.rdw
- home-assistant-component-tests.recollect_waste
- home-assistant-component-tests.recorder
- home-assistant-component-tests.reddit
- home-assistant-component-tests.remote
- home-assistant-component-tests.renault
- home-assistant-component-tests.reolink
- home-assistant-component-tests.repairs
- home-assistant-component-tests.rest
- home-assistant-component-tests.rest_command
- home-assistant-component-tests.rflink
- home-assistant-component-tests.rfxtrx
- home-assistant-component-tests.rhasspy
- home-assistant-component-tests.ridwell
- home-assistant-component-tests.ring
- home-assistant-component-tests.risco
- home-assistant-component-tests.rituals_perfume_genie
- home-assistant-component-tests.rmvtransport
- home-assistant-component-tests.roku
- home-assistant-component-tests.roomba
- home-assistant-component-tests.roon
- home-assistant-component-tests.rpi_power
- home-assistant-component-tests.rss_feed_template
- home-assistant-component-tests.rtsp_to_webrtc
- home-assistant-component-tests.ruckus_unleashed
- home-assistant-component-tests.ruuvi_gateway
- home-assistant-component-tests.ruuvitag_ble
- home-assistant-component-tests.sabnzbd
- home-assistant-component-tests.safe_mode
- home-assistant-component-tests.samsungtv
- home-assistant-component-tests.scene
- home-assistant-component-tests.schedule
- home-assistant-component-tests.scrape
- home-assistant-component-tests.screenlogic
- home-assistant-component-tests.script
- home-assistant-component-tests.search
- home-assistant-component-tests.season
- home-assistant-component-tests.select
- home-assistant-component-tests.sense
- home-assistant-component-tests.senseme
- home-assistant-component-tests.sensibo
- home-assistant-component-tests.sensor
- home-assistant-component-tests.sensorpro
- home-assistant-component-tests.sensorpush
- home-assistant-component-tests.sentry
- home-assistant-component-tests.senz
- home-assistant-component-tests.seventeentrack
- home-assistant-component-tests.sfr_box
- home-assistant-component-tests.sharkiq
- home-assistant-component-tests.shell_command
- home-assistant-component-tests.shelly
- home-assistant-component-tests.shopping_list
- home-assistant-component-tests.sia
- home-assistant-component-tests.sigfox
- home-assistant-component-tests.sighthound
- home-assistant-component-tests.signal_messenger
- home-assistant-component-tests.simplisafe
- home-assistant-component-tests.simulated
- home-assistant-component-tests.siren
- home-assistant-component-tests.skybell
- home-assistant-component-tests.slack
- home-assistant-component-tests.sleepiq
- home-assistant-component-tests.slimproto
- home-assistant-component-tests.sma
- home-assistant-component-tests.smappee
- home-assistant-component-tests.smart_meter_texas
- home-assistant-component-tests.smartthings
- home-assistant-component-tests.smarttub
- home-assistant-component-tests.smhi
- home-assistant-component-tests.smtp
- home-assistant-component-tests.snips
- home-assistant-component-tests.snmp
- home-assistant-component-tests.snooz
- home-assistant-component-tests.solaredge
- home-assistant-component-tests.solarlog
- home-assistant-component-tests.solax
- home-assistant-component-tests.soma
- home-assistant-component-tests.somfy_mylink
- home-assistant-component-tests.sonarr
- home-assistant-component-tests.songpal
- home-assistant-component-tests.sonos
- home-assistant-component-tests.soundtouch
- home-assistant-component-tests.spaceapi
- home-assistant-component-tests.spc
- home-assistant-component-tests.speedtestdotnet
- home-assistant-component-tests.spider
- home-assistant-component-tests.spotify
- home-assistant-component-tests.sql
- home-assistant-component-tests.squeezebox
- home-assistant-component-tests.srp_energy
- home-assistant-component-tests.ssdp
- home-assistant-component-tests.starline
- home-assistant-component-tests.startca
- home-assistant-component-tests.statistics
- home-assistant-component-tests.statsd
- home-assistant-component-tests.steam_online
- home-assistant-component-tests.steamist
- home-assistant-component-tests.stookalert
- home-assistant-component-tests.stream
- home-assistant-component-tests.stt
- home-assistant-component-tests.subaru
- home-assistant-component-tests.sun
- home-assistant-component-tests.surepetcare
- home-assistant-component-tests.switch
- home-assistant-component-tests.switch_as_x
- home-assistant-component-tests.switchbee
- home-assistant-component-tests.switchbot
- home-assistant-component-tests.switcher_kis
- home-assistant-component-tests.syncthing
- home-assistant-component-tests.syncthru
- home-assistant-component-tests.synology_dsm
- home-assistant-component-tests.system_health
- home-assistant-component-tests.system_log
- home-assistant-component-tests.tado
- home-assistant-component-tests.tag
- home-assistant-component-tests.tailscale
- home-assistant-component-tests.tankerkoenig
- home-assistant-component-tests.tasmota
- home-assistant-component-tests.tautulli
- home-assistant-component-tests.tcp
- home-assistant-component-tests.telegram
- home-assistant-component-tests.telegram_bot
- home-assistant-component-tests.tellduslive
- home-assistant-component-tests.template
- home-assistant-component-tests.tesla_wall_connector
- home-assistant-component-tests.text
- home-assistant-component-tests.thermobeacon
- home-assistant-component-tests.thermopro
- home-assistant-component-tests.thread
- home-assistant-component-tests.threshold
- home-assistant-component-tests.tibber
- home-assistant-component-tests.tile
- home-assistant-component-tests.tilt_ble
- home-assistant-component-tests.time_date
- home-assistant-component-tests.timer
- home-assistant-component-tests.tod
- home-assistant-component-tests.todoist
- home-assistant-component-tests.tolo
- home-assistant-component-tests.tomato
- home-assistant-component-tests.tomorrowio
- home-assistant-component-tests.toon
- home-assistant-component-tests.totalconnect
- home-assistant-component-tests.tplink
- home-assistant-component-tests.tplink_omada
- home-assistant-component-tests.traccar
- home-assistant-component-tests.trace
- home-assistant-component-tests.tractive
- home-assistant-component-tests.tradfri
- home-assistant-component-tests.trafikverket_ferry
- home-assistant-component-tests.trafikverket_train
- home-assistant-component-tests.trafikverket_weatherstation
- home-assistant-component-tests.transmission
- home-assistant-component-tests.transport_nsw
- home-assistant-component-tests.trend
- home-assistant-component-tests.tts
- home-assistant-component-tests.tuya
- home-assistant-component-tests.twentemilieu
- home-assistant-component-tests.twilio
- home-assistant-component-tests.twinkly
- home-assistant-component-tests.twitch
- home-assistant-component-tests.uk_transport
- home-assistant-component-tests.ukraine_alarm
- home-assistant-component-tests.unifi
- home-assistant-component-tests.unifi_direct
- home-assistant-component-tests.unifiprotect
- home-assistant-component-tests.universal
- home-assistant-component-tests.upb
- home-assistant-component-tests.upcloud
- home-assistant-component-tests.update
- home-assistant-component-tests.upnp
- home-assistant-component-tests.uptime
- home-assistant-component-tests.uptimerobot
- home-assistant-component-tests.usb
- home-assistant-component-tests.usgs_earthquakes_feed
- home-assistant-component-tests.utility_meter
- home-assistant-component-tests.uvc
- home-assistant-component-tests.vacuum
- home-assistant-component-tests.vallox
- home-assistant-component-tests.velbus
- home-assistant-component-tests.venstar
- home-assistant-component-tests.vera
- home-assistant-component-tests.verisure
- home-assistant-component-tests.version
- home-assistant-component-tests.vesync
- home-assistant-component-tests.vicare
- home-assistant-component-tests.vilfo
- home-assistant-component-tests.vizio
- home-assistant-component-tests.vlc_telnet
- home-assistant-component-tests.voicerss
- home-assistant-component-tests.volumio
- home-assistant-component-tests.volvooncall
- home-assistant-component-tests.vultr
- home-assistant-component-tests.wake_on_lan
- home-assistant-component-tests.wallbox
- home-assistant-component-tests.water_heater
- home-assistant-component-tests.watttime
- home-assistant-component-tests.waze_travel_time
- home-assistant-component-tests.weather
- home-assistant-component-tests.webhook
- home-assistant-component-tests.webostv
- home-assistant-component-tests.wemo
- home-assistant-component-tests.whirlpool
- home-assistant-component-tests.whois
- home-assistant-component-tests.wiffi
- home-assistant-component-tests.wilight
- home-assistant-component-tests.withings
- home-assistant-component-tests.wiz
- home-assistant-component-tests.wled
- home-assistant-component-tests.workday
- home-assistant-component-tests.worldclock
- home-assistant-component-tests.ws66i
- home-assistant-component-tests.wsdot
- home-assistant-component-tests.xbox
- home-assistant-component-tests.xiaomi
- home-assistant-component-tests.xiaomi_aqara
- home-assistant-component-tests.xiaomi_ble
- home-assistant-component-tests.xiaomi_miio
- home-assistant-component-tests.yale_smart_alarm
- home-assistant-component-tests.yalexs_ble
- home-assistant-component-tests.yamaha
- home-assistant-component-tests.yamaha_musiccast
- home-assistant-component-tests.yandex_transport
- home-assistant-component-tests.yandextts
- home-assistant-component-tests.yeelight
- home-assistant-component-tests.yolink
- home-assistant-component-tests.youless
- home-assistant-component-tests.zamg
- home-assistant-component-tests.zeroconf
- home-assistant-component-tests.zerproc
- home-assistant-component-tests.zha
- home-assistant-component-tests.zodiac
- home-assistant-component-tests.zone
- home-assistant-component-tests.zwave_js
- home-assistant-component-tests.zwave_me
- mkchromecast
- moonraker
- octoprint
- opendrop
- platformio
- pulseaudio-dlna
- python-matter-server (python310Packages.python-matter-server)
- python310Packages.PyChromecast
- python310Packages.aioesphomeapi
- python310Packages.aiohomekit
- python310Packages.aiohue
- python310Packages.boschshcpy
- python310Packages.brother
- python310Packages.devolo-home-control-api
- python310Packages.devolo-plc-api
- python310Packages.elgato
- python310Packages.envoy-reader
- python310Packages.envoy-utils
- python310Packages.hap-python
- python310Packages.home-assistant-chip-clusters
- python310Packages.home-assistant-chip-core
- python310Packages.homeassistant-stubs
- python310Packages.libpurecool
- python310Packages.libsoundtouch
- python310Packages.netdisco
- python310Packages.nettigo-air-monitor
- python310Packages.nibe
- python310Packages.nuheat
- python310Packages.openwebifpy
- python310Packages.pyairnow
- python310Packages.pyatv
- python310Packages.pybalboa
- python310Packages.pyinsteon
- python310Packages.python-miio
- python310Packages.python-otbr-api
- python310Packages.python-rabbitair
- python310Packages.pyvizio
- python310Packages.syrupy
- python310Packages.textual
- python310Packages.velbus-aio
- python310Packages.voluptuous-serialize
- python310Packages.webthing
- python310Packages.xknx
- python310Packages.yolink-api
- python310Packages.zeroconf
- python310Packages.zigpy-znp
- python310Packages.zwave-js-server-python
- python311Packages.PyChromecast
- python311Packages.aioesphomeapi
- python311Packages.aiohomekit
- python311Packages.aiohue
- python311Packages.boschshcpy
- python311Packages.brother
- python311Packages.devolo-home-control-api
- python311Packages.devolo-plc-api
- python311Packages.elgato
- python311Packages.envoy-reader
- python311Packages.envoy-utils
- python311Packages.hap-python
- python311Packages.hassil
- python311Packages.home-assistant-chip-clusters
- python311Packages.libpurecool
- python311Packages.libsoundtouch
- python311Packages.netdisco
- python311Packages.nettigo-air-monitor
- python311Packages.nuheat
- python311Packages.openwebifpy
- python311Packages.pyairnow
- python311Packages.pyatv
- python311Packages.pybalboa
- python311Packages.pyinsteon
- python311Packages.python-miio
- python311Packages.python-otbr-api
- python311Packages.python-rabbitair
- python311Packages.pyvizio
- python311Packages.velbus-aio
- python311Packages.voluptuous-serialize
- python311Packages.webthing
- python311Packages.xknx
- python311Packages.yolink-api
- python311Packages.zeroconf
- python311Packages.zigpy-znp
- python311Packages.zwave-js-server-python
- tauon

Output:
```bash
error: builder for '/nix/store/3yn5acpkv85h7dd9p35mmr7ichjfck1m-python3.10-vulcan-api-2.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./vulcan_api-2.3.0-py3-none-any.whl
       > Requirement already satisfied: aiohttp in /nix/store/gjzap442dv9x9894qr7n0dnl4slpzn1k-python3.10-aiohttp-3.8.3/lib/python3.10/site-packages (from vulcan-api==2.3.0) (3.8.3)
       > Requirement already satisfied: yarl in /nix/store/4xh11v32w55bmz9f1945a82a42yvz7ac-python3.10-yarl-1.8.2/lib/python3.10/site-packages (from vulcan-api==2.3.0) (1.8.2)
       > ERROR: Could not find a version that satisfies the requirement faust-cchardet (from vulcan-api) (from versions: none)
       > ERROR: No matching distribution found for faust-cchardet
       > 
       For full logs, run 'nix log /nix/store/3yn5acpkv85h7dd9p35mmr7ichjfck1m-python3.10-vulcan-api-2.3.0.drv'.
error: builder for '/nix/store/s6vf1294d9j1via8bdz33jvc30kjd7im-python3.11-vulcan-api-2.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > Processing ./vulcan_api-2.3.0-py3-none-any.whl
       > Requirement already satisfied: pyopenssl in /nix/store/0k18vnkywqmcap52knzmv2aj0a1s3ldj-python3.11-pyopenssl-23.0.0/lib/python3.11/site-packages (from vulcan-api==2.3.0) (23.0.0)
       > Requirement already satisfied: uonet-request-signer-hebe in /nix/store/j7nyb08rha4abs5ab632bi7ybr3s68rq-python3.11-uonet-request-signer-hebe-0.1.1/lib/python3.11/site-packages (from vulcan-api==2.3.0) (0.1.1)
       > Requirement already satisfied: pytz in /nix/store/bwm5ajxs2f4dgbklsj8x798i65i79yks-python3.11-pytz-2022.7.1/lib/python3.11/site-packages (from vulcan-api==2.3.0) (2022.7.1)
       > Requirement already satisfied: aenum in /nix/store/ajyjdy752mgmz30qm8kf9vm5j40cr8m3-python3.11-aenum-3.1.11/lib/python3.11/site-packages (from vulcan-api==2.3.0) (3.1.11)
       > Requirement already satisfied: related in /nix/store/jdxsb6mih2ppjlpdk087i6vskg7iinqz-python3.11-related-0.7.3/lib/python3.11/site-packages (from vulcan-api==2.3.0) (0.7.3)
       > Requirement already satisfied: aiohttp in /nix/store/zvvmdrbwxzjnqk1ynl2589icp186kyq0-python3.11-aiohttp-3.8.3/lib/python3.11/site-packages (from vulcan-api==2.3.0) (3.8.3)
       > ERROR: Could not find a version that satisfies the requirement faust-cchardet (from vulcan-api) (from versions: none)
       > ERROR: No matching distribution found for faust-cchardet
       > 
       For full logs, run 'nix log /nix/store/s6vf1294d9j1via8bdz33jvc30kjd7im-python3.11-vulcan-api-2.3.0.drv'.
error: builder for '/nix/store/rwlp6jdg8bniqb5bb7i1v9x3n6yiz4id-python3.10-vulcan-api-2.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./vulcan_api-2.3.0-py3-none-any.whl
       > Requirement already satisfied: aiohttp in /nix/store/lcgdlyg6khjj210pq1i0anjdblbqc7iy-python3.10-aiohttp-3.8.1/lib/python3.10/site-packages (from vulcan-api==2.3.0) (3.8.1)
       > Requirement already satisfied: yarl in /nix/store/4xh11v32w55bmz9f1945a82a42yvz7ac-python3.10-yarl-1.8.2/lib/python3.10/site-packages (from vulcan-api==2.3.0) (1.8.2)
       > ERROR: Could not find a version that satisfies the requirement faust-cchardet (from vulcan-api) (from versions: none)
       > ERROR: No matching distribution found for faust-cchardet
       > 
       For full logs, run 'nix log /nix/store/rwlp6jdg8bniqb5bb7i1v9x3n6yiz4id-python3.10-vulcan-api-2.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/blh42c9i4dc2wqpggbjzzd8vbd0cdl12-homeassistant-test-vulcan-2023.3.0.drv' failed to build
error: builder for '/nix/store/x3m3pldq5mxba2ba8c2va2bgsbn2cg4w-python3.10-pyairnow-1.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > Successfully built pyairnow
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./pyairnow-1.2.1-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement aiohttp<4.0.0,>=3.8.3 (from pyairnow) (from versions: none)
       > ERROR: No matching distribution found for aiohttp<4.0.0,>=3.8.3
       > 
       For full logs, run 'nix log /nix/store/x3m3pldq5mxba2ba8c2va2bgsbn2cg4w-python3.10-pyairnow-1.2.1.drv'.
error: 1 dependencies of derivation '/nix/store/l5f8yzcx2085vpw8yxb4lprqdki2nznj-homeassistant-test-airnow-2023.3.0.drv' failed to build
error: builder for '/nix/store/s2skjwlpvf7fxd17159ss5zz68jb12c5-python3.11-syrupy-4.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/nmw26a6c82q1ipbj1wi0i3kk5j2z8fr5-python3.11-invoke-1.7.3/lib/python3.11/site-packages/invoke/tasks.py", line 76, in __init__
       >     self.positional = self.fill_implicit_positionals(positional)
       >                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/nmw26a6c82q1ipbj1wi0i3kk5j2z8fr5-python3.11-invoke-1.7.3/lib/python3.11/site-packages/invoke/tasks.py", line 167, in fill_implicit_positionals
       >     args, spec_dict = self.argspec(self.body)
       >                       ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/nmw26a6c82q1ipbj1wi0i3kk5j2z8fr5-python3.11-invoke-1.7.3/lib/python3.11/site-packages/invoke/tasks.py", line 153, in argspec
       >     spec = inspect.getargspec(func)
       >            ^^^^^^^^^^^^^^^^^^
       > AttributeError: module 'inspect' has no attribute 'getargspec'. Did you mean: 'getargs'?
       For full logs, run 'nix log /nix/store/s2skjwlpvf7fxd17159ss5zz68jb12c5-python3.11-syrupy-4.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/mzksnwfvnc1jbpx3cprh4gfvzkm7nfm1-python3.11-textual-0.10.1.drv' failed to build
error: builder for '/nix/store/ay1bi7ianvcd3afg72is291krxrpbpng-python3.10-textual-0.10.1.drv' failed with exit code 1;
       last 10 log lines:
       > running install tests
       > no Makefile or custom installCheckPhase, doing nothing
       > pythonCatchConflictsPhase
       > pythonRemoveBinBytecodePhase
       > pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: textual
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > Disabled tests path "tests/snapshot_tests/test_snapshots.py" does not exist. Aborting
       For full logs, run 'nix log /nix/store/ay1bi7ianvcd3afg72is291krxrpbpng-python3.10-textual-0.10.1.drv'.
error: 1 dependencies of derivation '/nix/store/g0636pnfv3nmmxslxiqvzlxhnij2xb61-rich-cli-1.8.0.drv' failed to build
error: builder for '/nix/store/sxfsphcj7cxgpy7fm3fn34qp7bf66yvk-python3.11-nibe-2.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       >     def __str__(self) -> str:
       > >       messages = ", ".join(str(exception) for exception in self._exceptions)
       > E       AttributeError: 'ReadExceptionGroup' object has no attribute '_exceptions'
       >
       > nibe/exceptions.py:58: AttributeError
       > =========================== short test summary info ============================
       > FAILED tests/connection/test_init.py::test_read_coils - AttributeError: 'ReadExceptionGroup' object has no attribute '_exceptions'
       > ======================== 1 failed, 151 passed in 1.34s =========================
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/sxfsphcj7cxgpy7fm3fn34qp7bf66yvk-python3.11-nibe-2.0.0.drv'.
error: builder for '/nix/store/9dhn30s33dy78ch7hmlqlxjvqw4hcjar-python3.11-mobly-1.12.1.drv' failed with exit code 1;
       last 10 log lines:
       >   /build/source/mobly/utils.py:23: DeprecationWarning: 'pipes' is deprecated and slated for removal in Python 3.13
       >     import pipes
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/mobly/controllers/android_device_lib/callback_handler_test.py::CallbackHandlerTest::test_callback_id_property - AssertionError: "can't set attribute" does not match "property 'callback_id...
       > FAILED tests/mobly/snippet/callback_handler_base_test.py::CallbackHandlerBaseTest::test_callback_id_property - AssertionError: "can't set attribute" does not match "property 'callback_id...
       > FAILED tests/mobly/snippet/callback_handler_base_test.py::CallbackHandlerBaseTest::test_timeout_property - AssertionError: "can't set attribute" does not match "property 'rpc_max_tim...
       > ============= 3 failed, 733 passed, 1 skipped, 1 warning in 4.17s ==============
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9dhn30s33dy78ch7hmlqlxjvqw4hcjar-python3.11-mobly-1.12.1.drv'.
error: 1 dependencies of derivation '/nix/store/xzw7yy0gh66d1d1v0f49c5nhflmbih1b-python3.11-home-assistant-chip-core-2023.2.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/z49hi283ys8af1j5fygny95adn6m4bdk-python3-3.11.2-env.drv' failed to build
error: 2 dependencies of derivation '/nix/store/h69c3y511bbc91xd8yfx36rhbsypj34x-python3.11-python-matter-server-3.1.0.drv' failed to build
error: builder for '/nix/store/9b24axribqaa400y2answzcsqvhn3jc6-homeassistant-test-otbr-2023.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > ------------------------------ Captured log call -------------------------------
       > 2023-03-02 10:33:46.874 INFO     MainThread homeassistant.loader:loader.py:588 Loaded hassio from homeassistant.components.hassio
       > 2023-03-02 10:33:46.874 INFO     MainThread tests.common:common.py:1260 Adding mock integration: hassio
       > --------------------------- snapshot report summary ----------------------------
       >
       > =========================== short test summary info ============================
       > FAILED tests/components/otbr/test_config_flow.py::test_config_flow_single_entry[hassio] - ModuleNotFoundError: No module named 'zhaquirks'
       > FAILED tests/components/otbr/test_config_flow.py::test_config_flow_single_entry[user] - ModuleNotFoundError: No module named 'zhaquirks'
       > ========================= 2 failed, 32 passed in 9.69s =========================
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9b24axribqaa400y2answzcsqvhn3jc6-homeassistant-test-otbr-2023.3.0.drv'.
error: builder for '/nix/store/hyxgmnyxaa70xwqm5vvvbylkmz21q3g1-homeassistant-test-websocket_api-2023.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > --------------------------- Captured stderr teardown ---------------------------
       > INFO:aiohttp.access:127.0.0.1 [02/Mar/2023:10:33:44 +0000] "GET /api/websocket HTTP/1.1" 101 0 "-" "Python/3.10 aiohttp/3.8.1"
       > ---------------------------- Captured log teardown -----------------------------
       > 2023-03-02 10:33:46.566 INFO     MainThread aiohttp.access:web_log.py:206 127.0.0.1 [02/Mar/2023:10:33:44 +0000] "GET /api/websocket HTTP/1.1" 101 0 "-" "Python/3.10 aiohttp/3.8.1"
       > --------------------------- snapshot report summary ----------------------------
       >
       > =========================== short test summary info ============================
       > FAILED tests/components/websocket_api/test_commands.py::test_subscribe_unsubscribe_events - AssertionError: assert 10 == (10 + 1)
       > ======================== 1 failed, 92 passed in 10.98s =========================
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/hyxgmnyxaa70xwqm5vvvbylkmz21q3g1-homeassistant-test-websocket_api-2023.3.0.drv'.
error: builder for '/nix/store/rqvz3wbi409ln9kn7zsr3wdhdf8v8b6z-homeassistant-test-modbus-2023.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > --------------------------- Captured stderr teardown ---------------------------
       > WARNING:homeassistant.components.modbus.modbus:modbus modbusTest communication closed
       > ---------------------------- Captured log teardown -----------------------------
       > 2023-03-02 10:33:54.670 WARNING  MainThread homeassistant.components.modbus.modbus:modbus.py:370 modbus modbusTest communication closed
       > --------------------------- snapshot report summary ----------------------------
       >
       > =========================== short test summary info ============================
       > FAILED tests/components/modbus/test_init.py::test_pymodbus_connect_fail - AssertionError: assert 'test connect exception' in ''
       > ======================== 1 failed, 315 passed in 16.49s ========================
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/rqvz3wbi409ln9kn7zsr3wdhdf8v8b6z-homeassistant-test-modbus-2023.3.0.drv'.
error: builder for '/nix/store/m1297f4dszdqdls1zkriwmsr28y4lbb9-python3.11-homeassistant-stubs-2023.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > Successfully built homeassistant-stubs
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./homeassistant_stubs-2023.3.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement homeassistant==2023.3.0 (from homeassistant-stubs) (from versions: none)
       > ERROR: No matching distribution found for homeassistant==2023.3.0
       > 
       For full logs, run 'nix log /nix/store/m1297f4dszdqdls1zkriwmsr28y4lbb9-python3.11-homeassistant-stubs-2023.3.0.drv'.
```
