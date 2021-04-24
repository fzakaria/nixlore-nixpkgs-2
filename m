From: "aesyondu" <aesyondu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark on MacOS
Date: Sat, 24 Apr 2021 13:00:41 +0000
Message-ID: <103944.c826089516@nixpkgs.nixlore.dev>
In-Reply-To: <103944@nixpkgs.nixlore.dev>
References: <103944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103944#issuecomment-826089516
X-GitHub-Login: aesyondu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue:

envinfo
```
  System:
    OS: macOS 10.15.7
    CPU: (8) x64 Intel(R) Core(TM) i5-1038NG7 CPU @ 2.00GHz
    Memory: 773.68 MB / 16.00 GB
    Shell: 5.7.1 - /bin/zsh
  Binaries:
    Node: 15.8.0 - ~/.asdf/installs/nodejs/15.8.0/bin/node
    npm: 7.5.1 - ~/.asdf/installs/nodejs/15.8.0/bin/npm
  Managers:
    Composer: 2.0.11 - /usr/local/bin/composer
    Homebrew: 3.1.3 - /usr/local/bin/brew
    pip3: 21.0.1 - /usr/local/bin/pip3
    RubyGems: 3.1.4 - /Users/arvinsevilla/.asdf/shims/gem
  Utilities:
    Make: 3.81 - /usr/bin/make
    GCC: 10.15. - /usr/bin/gcc
    Git: 2.30.1 - /usr/local/bin/git
    Clang: 12.0.0 - /usr/bin/clang
    FFmpeg: 4.3.2 - /usr/local/bin/ffmpeg
  Servers:
    Apache: 2.4.41 - /usr/sbin/apachectl
  Virtualization:
    Docker: 20.10.5 - /usr/local/bin/docker
    VirtualBox: 6.1.18 - /usr/local/bin/vboxmanage
  IDEs:
    Android Studio: 4.1 AI-201.8743.12.41.7199119
    Emacs: 27.2 - /usr/local/bin/emacs
    Nano: 2.0.6 - /usr/bin/nano
    VSCode: 1.55.2 - /usr/local/bin/code
    Vim: 8.2 - /run/current-system/sw/bin/vim
    Xcode: /undefined - /usr/bin/xcodebuild
  Languages:
    Bash: 4.4.23 - /run/current-system/sw/bin/bash
    Perl: 5.18.4 - /usr/bin/perl
    PHP: 7.3.11 - /usr/bin/php
    Protoc: 3.15.6 - /usr/local/bin/protoc
    Python: 2.7.16 - /usr/bin/python
    Python3: 3.9.2 - /usr/local/bin/python3
    Ruby: 2.7.2 - /Users/arvinsevilla/.asdf/shims/ruby
  Databases:
    MySQL: 10.15 - /usr/local/bin/mysql
    SQLite: 3.28.0 - /usr/bin/sqlite3
  Browsers:
    Chrome: 90.0.4430.85
    Edge: 90.0.818.46
    Firefox: 88.0
    Firefox Developer Edition: 88.0
    Safari: 14.1
    Safari Technology Preview: 14.2
```
Below are `*.crash` reports from `console.app`

androiddump
```
Process:               androiddump [1820]
Path:                  /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/androiddump
Identifier:            androiddump
Version:               0
Code Type:             X86-64 (Native)
Parent Process:        .Wireshark-wrapped [1814]
Responsible:           .Wireshark-wrapped [1814]
User ID:               502

Date/Time:             2021-04-24 20:51:42.388 +0800
OS Version:            Mac OS X 10.15.7 (19H524)
Report Version:        12
Bridge OS Version:     5.2 (18P4346)
Anonymous UUID:        661F54FF-184A-3DDF-B0DE-F583639B30EF


Time Awake Since Boot: 640 seconds

System Integrity Protection: enabled

Crashed Thread:        0

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    DYLD, [0x1] Library missing

Application Specific Information:
dyld: launch, loading dependent libraries

Dyld Error Message:
  Library not loaded: libwiretap.11.dylib
  Referenced from: /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/androiddump
  Reason: image not found

Binary Images:
       0x10688e000 -        0x10689bff7 +androiddump (0) /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/androiddump
       0x106b59000 -        0x106beaf47  dyld (750.6) <326C6480-04F4-3164-A363-53079A148E2F> /usr/lib/dyld

```
ciscodump
```
Process:               ciscodump [1822]
Path:                  /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/ciscodump
Identifier:            ciscodump
Version:               0
Code Type:             X86-64 (Native)
Parent Process:        .Wireshark-wrapped [1814]
Responsible:           .Wireshark-wrapped [1814]
User ID:               502

Date/Time:             2021-04-24 20:51:42.393 +0800
OS Version:            Mac OS X 10.15.7 (19H524)
Report Version:        12
Bridge OS Version:     5.2 (18P4346)
Anonymous UUID:        661F54FF-184A-3DDF-B0DE-F583639B30EF


Time Awake Since Boot: 640 seconds

System Integrity Protection: enabled

Crashed Thread:        0

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    DYLD, [0x1] Library missing

Application Specific Information:
dyld: launch, loading dependent libraries

Dyld Error Message:
  Library not loaded: libwsutil.12.dylib
  Referenced from: /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/ciscodump
  Reason: image not found

Binary Images:
       0x1034ef000 -        0x1034f8fff +ciscodump (0) /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/ciscodump
       0x1076b5000 -        0x107746f47  dyld (750.6) <326C6480-04F4-3164-A363-53079A148E2F> /usr/lib/dyld

```
randpktdump
```
Process:               randpktdump [1821]
Path:                  /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/randpktdump
Identifier:            randpktdump
Version:               0
Code Type:             X86-64 (Native)
Parent Process:        .Wireshark-wrapped [1814]
Responsible:           .Wireshark-wrapped [1814]
User ID:               502

Date/Time:             2021-04-24 20:51:42.391 +0800
OS Version:            Mac OS X 10.15.7 (19H524)
Report Version:        12
Bridge OS Version:     5.2 (18P4346)
Anonymous UUID:        661F54FF-184A-3DDF-B0DE-F583639B30EF


Time Awake Since Boot: 640 seconds

System Integrity Protection: enabled

Crashed Thread:        0

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    DYLD, [0x1] Library missing

Application Specific Information:
dyld: launch, loading dependent libraries

Dyld Error Message:
  Library not loaded: libwiretap.11.dylib
  Referenced from: /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/randpktdump
  Reason: image not found

Binary Images:
       0x105412000 -        0x10541afff +randpktdump (0) /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/randpktdump
       0x110c04000 -        0x110c95f47  dyld (750.6) <326C6480-04F4-3164-A363-53079A148E2F> /usr/lib/dyld

```
sshdump
```
Process:               sshdump [1823]
Path:                  /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/sshdump
Identifier:            sshdump
Version:               0
Code Type:             X86-64 (Native)
Parent Process:        .Wireshark-wrapped [1814]
Responsible:           .Wireshark-wrapped [1814]
User ID:               502

Date/Time:             2021-04-24 20:51:42.394 +0800
OS Version:            Mac OS X 10.15.7 (19H524)
Report Version:        12
Bridge OS Version:     5.2 (18P4346)
Anonymous UUID:        661F54FF-184A-3DDF-B0DE-F583639B30EF


Time Awake Since Boot: 640 seconds

System Integrity Protection: enabled

Crashed Thread:        0

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    DYLD, [0x1] Library missing

Application Specific Information:
dyld: launch, loading dependent libraries

Dyld Error Message:
  Library not loaded: libwsutil.12.dylib
  Referenced from: /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/sshdump
  Reason: image not found

Binary Images:
       0x1013b8000 -        0x1013bfff7 +sshdump (0) /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/sshdump
       0x106f11000 -        0x106fa2f47  dyld (750.6) <326C6480-04F4-3164-A363-53079A148E2F> /usr/lib/dyld

```
udpdump
```
Process:               udpdump [1824]
Path:                  /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/udpdump
Identifier:            udpdump
Version:               0
Code Type:             X86-64 (Native)
Parent Process:        .Wireshark-wrapped [1814]
Responsible:           .Wireshark-wrapped [1814]
User ID:               502

Date/Time:             2021-04-24 20:51:42.398 +0800
OS Version:            Mac OS X 10.15.7 (19H524)
Report Version:        12
Bridge OS Version:     5.2 (18P4346)
Anonymous UUID:        661F54FF-184A-3DDF-B0DE-F583639B30EF


Time Awake Since Boot: 640 seconds

System Integrity Protection: enabled

Crashed Thread:        0

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    DYLD, [0x1] Library missing

Application Specific Information:
dyld: launch, loading dependent libraries

Dyld Error Message:
  Library not loaded: libwsutil.12.dylib
  Referenced from: /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/udpdump
  Reason: image not found

Binary Images:
       0x10eabb000 -        0x10eac1ff7 +udpdump (0) /Volumes/VOLUME/*/Wireshark.app/Contents/MacOS/extcap/udpdump
       0x10eac7000 -        0x10ebc1ff3 +libglib-2.0.0.dylib (0) /Volumes/VOLUME/*/libglib-2.0.0.dylib
       0x10f6a5000 -        0x10f736f47  dyld (750.6) <326C6480-04F4-3164-A363-53079A148E2F> /usr/lib/dyld

```
Hope this helps.

EDIT:
```
libwiretap.11.dylib
libwsutil.12.dylib
```
