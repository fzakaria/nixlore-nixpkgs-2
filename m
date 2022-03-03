From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Thu, 03 Mar 2022 16:00:09 +0000
Message-ID: <161596.c1058195806@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#issuecomment-1058195806
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt i'm interested to try Mycroft out. Thanks for packaging it and notifying me!

>Mimic is missing

we have Mimic (1) packaged (but it does not sound very natural). should be OK as default for now

https://github.com/nixos/nixpkgs/blob/master/pkgs/applications/audio/mimic/default.nix

>Can't find an audio output in the VM

maybe that can be emulated?

>tensorflow==1.13.1
>Well, that may well be impossible for us to package.

because it's very old ([Feb 25, 2019](https://github.com/tensorflow/tensorflow/releases/tag/v1.13.1))? we have 2.7.1, 2.8 is latest

their latest release is also from 2019. looks kind of abandoned that repo

maybe ask upstream what's going on there

do you know the situation with [Porcupine](https://github.com/Picovoice/porcupine)? the repo license is apache2, but the website lists pricing. is it fully usable as free software?

have you looked at previous attempts to package mycroft?

https://github.com/NixOS/nixpkgs/pull/87621
https://github.com/NixOS/nixpkgs/pull/36248
https://github.com/newAM/nixpkgs/tree/mycroft
