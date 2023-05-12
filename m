From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird crashes on startup if hardware acceleration is enabled
Date: Fri, 12 May 2023 12:03:49 +0000
Message-ID: <231347.c1545637184@nixpkgs.nixlore.dev>
In-Reply-To: <231347@nixpkgs.nixlore.dev>
References: <231347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231347#issuecomment-1545637184
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the output if I try to reset toolbars and add-ons. It still crashes on startup with this output
```
; thunderbird --safe-mode                                                                                                                                                                                                                                              # zsh 

(thunderbird:73078): Gtk-WARNING **: 14:01:29.119: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:29.119: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:29.304: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:29.304: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:29.361: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:29.361: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:29.379: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:29.379: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:31.027: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:31.027: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:31.084: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:31.084: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:31.102: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73078): Gtk-WARNING **: 14:01:31.102: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

# ~                                                                                                                                                                                                                                                       as 🧙 at 14:01:33 ❄ 
;                                                                                                                                                                                                                                                              # took 4s zsh 
(thunderbird:73174): Gtk-WARNING **: 14:01:33.899: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:33.899: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.108: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.108: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.162: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.162: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.179: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.179: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.329: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.329: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.385: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.385: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.403: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(thunderbird:73174): Gtk-WARNING **: 14:01:34.403: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

(/nix/store/ig3rjvdr02k0pw63fhk27wj8ai35k5vd-thunderbird-102.10.1/lib/thunderbird/thunderbird:73296): Gtk-WARNING **: 14:01:34.857: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(/nix/store/ig3rjvdr02k0pw63fhk27wj8ai35k5vd-thunderbird-102.10.1/lib/thunderbird/thunderbird:73296): Gtk-WARNING **: 14:01:34.857: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name
ExceptionHandler::GenerateDump cloned child 73364
ExceptionHandler::WaitForContinueSignal waiting for continue signal...
ExceptionHandler::SendContinueSignalToChild sent continue signal to child
Exiting due to channel error.

(crashreporter:73365): Gtk-WARNING **: 14:01:35.258: Theme parsing error: gtk.css:1649:16: '-gtk-icon-size' is not a valid property name

(crashreporter:73365): Gtk-WARNING **: 14:01:35.258: Theme parsing error: gtk.css:1652:16: '-gtk-icon-size' is not a valid property name

```
