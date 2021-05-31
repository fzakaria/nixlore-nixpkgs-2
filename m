From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-eeprom: 2021-03-18 -> 2021.04.29-138a1
Date: Mon, 31 May 2021 18:11:04 +0000
Message-ID: <125107.c851622621@nixpkgs.nixlore.dev>
In-Reply-To: <125107@nixpkgs.nixlore.dev>
References: <125107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125107#issuecomment-851622621
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125107` at cca7b800 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- raspberrypi-eeprom

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'IGNORE_DPKG_CHECKSUMS=$LOCAL_MODE' doesn't match anything in file 'rpi-eeprom-update'
Near pkgs/os-specific/linux/raspberrypi-eeprom/default.nix:50:0:
```
   |
50 |     description = "Installation scripts and binaries for the closed sourced Raspberry Pi 4 EEPROMs";
   | ^
```
