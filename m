From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yate: 6.1.0-1 -> 6.4.0-1
Date: Sat, 29 Jan 2022 04:53:59 +0000
Message-ID: <143292.c1024834429@nixpkgs.nixlore.dev>
In-Reply-To: <143292@nixpkgs.nixlore.dev>
References: <143292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143292#issuecomment-1024834429
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-143292]$ ./results/yate/bin/yate --version
Yate 6.4.0 1 r6506

[nix-shell:~/.cache/nixpkgs-review/pr-143292]$ ./results/yate/bin/yate
Yate (2916923) is starting Sat Jan 29 04:52:02 2022
Loaded module CdrBuild
Loaded module CdrCombine
Loaded module CdrFile
Loaded module RegexRoute
Loaded module ToneGen
Loaded module ToneDetector
Loaded module WaveFile
Loaded module ExtModule
Loaded module Conference
Loaded module MOH
Loaded module PBX
Loaded module DumbChannel
Loaded module Call Forker
Loaded module MUX
Loaded module YRTP
Loaded module YSTUN
Loaded module SIP Channel
Loaded module YIAX
Loaded module YJingle
Loaded module YSOCKS
Loaded module File Transfer
Loaded module FileInfo
Loaded module GVoice
Loaded module Javascript
Loaded module Call Generator
Loaded module Analyzer
Loaded module RManager
Loaded module MsgSniffer
Loaded module WireSniff
Loaded module iLBC - based on iLBC reference library
Loaded module iLBC - based on WebRTC iLBC library version 1.1.1
Loaded module iSAC floating point - based on WebRTC iSAC library version 4.3.0 (SPL version 1.2.0)
Loaded module G722 - based on WebRTC G.722 library version 2.0.0
Loaded module OpenSSL - based on OpenSSL 1.1.1m  14 Dec 2021
Loaded module PBX for database
Loaded module Late Router
Loaded module Call Parking
Loaded module Queues
Loaded module Queues Notify
Loaded module Registration from file
Loaded module Accounts from file
Loaded module Register for database
Loaded module CallCounters
Loaded module Cpu
Loaded module CCongestion
Loaded module DbWave
Loaded module Radius client
Loaded module SNMP Agent
Loaded module Monitoring
Loaded module SIP Features
Loaded module Heartbeat
Loaded module Clustering
Loaded module MGCP-GW
Loaded module MGCP-CA
Loaded module MRCP
Loaded module Presence
Loaded module Subscriptions
Loaded module Users Management
Loaded module Signalling Channel
Loaded module Analog Channel
Loaded module Cisco SM
Loaded module SigTransport
Loaded module Analog Detector
Loaded module Cache
Loaded module Event Logs
Loaded module Jabber Server
Loaded module Jabber Server Features
Initializing plugins
Initializing module Jabber Server Features
Initializing module Jabber Server
2022-01-29_04:52:02.685270 <jbserverengine:NOTE> Failed to load entity caps from '/nix/store/sydngjfxpr302h5lsfjd55ibl0y42fwr-yate-6.4.0-1/etc/yate/jabberentitycaps.xml': I/O error 2 'No such file or directory'
2022-01-29_04:52:02.685278 <jbserverengine:NOTE> No domains configured
Initializing module Event Logs
Initializing module Analog Detector
Initializing module SigTransport
Initializing module Cisco SM
Initializing module Subscriptions
Initializing module MGCP Call Agent
Initializing module Clustering
Initializing module DbWave
Initializing module Cpu
2022-01-29_04:52:02.686418 <cpuload:NOTE> Updating CPU core number from 1 to 16
Initializing module OpenSSL
Initializing module Javascript
Initializing module YSOCKS
Initializing module MUX
Initializing module CdrFile
Initializing module CdrBuild
Initializing module CdrCombine
Initializing module RegexRoute
Initializing module ToneGen
Initializing module ToneDetector
Initializing module WaveFile
Initializing module ExtModule
Initializing module Conference
Initializing module MOH
Initializing module PBX
Initializing module DumbChannel
DumbChannel initialized
Initializing module Call Forker
Initializing module YRTP
Initializing module YSTUN
Initializing module SIP Channel
Initializing module YIAX
Initializing module YJingle
2022-01-29_04:52:02.695051 <jingle:NOTE> Module initialized: localip=MISSING jingle_version=1 singletone=true pending_timeout=10000 anonymous_caller=unk_caller codecs=mulaw,alaw
Initializing module File Transfer
Initializing module FileInfo
Initializing module GVoice
Initializing module Call Generator
Initializing module Analyzer
Initializing module RManager
Initializing module MsgSniffer
Initializing module WireSniff
Initializing module iLBC webrtc
Initializing module iSAC
Initializing module G722
Initializing module PBX for database
Initializing module Late Router
Initializing module Call Parking
Initializing module Queues for database
Initializing module Queues Notify
Initializing module Register from file
Initializing module Accounts from file
Initializing module Register for database
Initializing module CCongestion
Initializing module Radius client
2022-01-29_04:52:02.695768 <yradius:NOTE> Local address not set or invalid. Radius functions disabled
Initializing module SNMP Agent
2022-01-29_04:52:02.698480 <NOTE> Failed to open config file '/nix/store/sydngjfxpr302h5lsfjd55ibl0y42fwr-yate-6.4.0-1/etc/yate/snmp_data.conf', using defaults (2: No such file or directory)
2022-01-29_04:52:02.698493 <WARN> Failed to save config file '/nix/store/sydngjfxpr302h5lsfjd55ibl0y42fwr-yate-6.4.0-1/etc/yate/snmp_data.conf' (30: Read-only file system)
2022-01-29_04:52:02.698585 <snmpagent:WARN> Could not bind SNMP UDP Listener, error 13 Permission denied
Initializing module Monitoring
Initializing module SIP Features
Initializing module MGCP Gateway
Initializing module MrcpSpeech
Initializing module Presence
Initializing module Users Management
Initializing module Signalling Channel
2022-01-29_04:52:02.709274 <sig:NOTE> Section 'tcapuser_test'. Unknown/missing type '(null)'
Initializing module Analog Channel
Initializing module Cache
Initialization complete
2022-01-29_04:52:02.709464 <jabber:NOTE> Changing supported compression formats to '(null)' old='zlib'
Yate engine is initialized and starting up on applePrincess
2022-01-29_04:52:03.688366 <cpuload:NOTE> Updating CPU core number from 1 to 16
^CYate engine is shutting down with code 0
2022-01-29_04:52:25.017579 <WARN> Failed to save config file '/nix/store/sydngjfxpr302h5lsfjd55ibl0y42fwr-yate-6.4.0-1/etc/yate/snmp_data.conf' (30: Read-only file system)
2022-01-29_04:52:25.221151 <NOTE> Soft cancelling 4 running threads
Unloading module Cache
Unloading module Analog Channel
Unloading module Signalling Channel
Unloaded module Users Management
Unloaded module Presence
Unloading module MRCP
2022-01-29_04:52:25.231811 <WARN> Unloading 'mgcpgw' removed 0 out of 1 plugins
Unloading module Heartbeat
Unloading module SIP Features
Unloaded module Monitoring
2022-01-29_04:52:25.231864 <WARN> Unloading 'ysnmpagent' removed 0 out of 1 plugins
Unloaded module Radius client
Unloading module CCongestion
Unloading module CallCounters
Unloading module Register for database
Unload module Registration from file
Unloading module Queues Notify
Unloading module Queues
Unloading module Call Parking
Unloading module Late Router
Unloading module PBX for database
Unloading module G722 with 0 codecs still in use
Unloading module iSAC with 0 codecs still in use
Unloading module iLBC webrtc with 0 codecs still in use
Unloading module iLBC with 0 codecs still in use
2022-01-29_04:52:25.232296 <WARN> Unloading 'rmanager' removed 0 out of 1 plugins
Unloading module Analyzer
Unloading module Call Generator, clearing 0 calls
Unloading module GVoice
Unloading module FileInfo
2022-01-29_04:52:25.232356 <WARN> Unloading 'yjinglechan' removed 0 out of 1 plugins
Unloading module YIAX
2022-01-29_04:52:25.232383 <WARN> Unloading 'ysipchan' removed 0 out of 1 plugins
Unloading module YSTUN
Unloading module YRTP
Unloading module Call Forker
Unloading module DumbChannel
Unloading module PBX
Unloading module MOH
Unloading module Conference
2022-01-29_04:52:25.232542 <WARN> Unloading 'extmodule' removed 0 out of 1 plugins
Unloading module ToneDetector
Unloading module ToneGen
Unloading module CdrCombine
Unloading module CdrBuild
Unloading module CdrFile
Unloading module MUX
Unloading module YSOCKS
Unloading module File Transfer
2022-01-29_04:52:25.233181 <WARN> Unloading 'javascript' removed 0 out of 1 plugins
Unloading module OpenSSL
Unloading module Cpu
Unloading module Clustering
2022-01-29_04:52:25.233277 <WARN> Unloading 'mgcpca' removed 0 out of 1 plugins
Unloading module Subscriptions
Unloading module Cisco SM
Unloading module SigTransport
Unloading module Analog Detector
Unloading module Event Logs
Unloading module Jabber Server
Unloading module Jabber Server Features
2022-01-29_04:52:25.233516 <WARN> Exiting with 0 locked mutexes and 8 plugins loaded!
Yate (2916923) is stopping Sat Jan 29 04:52:25 2022
Unloading module MGCP-CA
Unloading module MGCP-GW
Unloaded module SNMP Agent
Unloading module RManager
Unloading module Javascript
Unloading module YJingle
Unloading module SIP Channel
Unloading module ExtModule
```
Change looks good to me
