From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] liblinphone: 4.4.35 -> 4.5.1
Date: Fri, 02 Apr 2021 08:56:44 +0000
Message-ID: <118297.c812433616@nixpkgs.nixlore.dev>
In-Reply-To: <118297@nixpkgs.nixlore.dev>
References: <118297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118297#issuecomment-812433616
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118297` at 1f8dc495 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- belle-sip
- liblinphone
- lime
- linphone

  9 packages built successfully:

- bctoolbox
- belcard
- belr
- bzrtp
- mediastreamer
- mediastreamer-openh264
- msilbc
- ortp
- trx

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/mediastreamer/default.nix:105:5:
```
    |
105 |     license = licenses.gpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/mediastreamer/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 118297` at 1f8dc495 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- bctoolbox
- belcard
- belle-sip
- belr
- bzrtp
- liblinphone
- lime
- linphone
- mediastreamer
- mediastreamer-openh264
- msilbc
- ortp
- trx

  6 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/lime/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `mediastreamer-openh264`.
Near pkgs/development/libraries/liblinphone/default.nix:33:3:
```
   |
33 | , mediastreamer-openh264
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/mediastreamer/default.nix:105:5:
```
    |
105 |     license = licenses.gpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/mediastreamer/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/development/libraries/liblinphone/default.nix:16:3:
```
   |
16 | , git
   |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/libraries/liblinphone/default.nix:13:3:
```
   |
13 | , fetchurl
   |   ^
```
