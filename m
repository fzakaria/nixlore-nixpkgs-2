From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: 2.2.1 -> 2.2.2
Date: Sat, 07 Aug 2021 05:14:28 +0000
Message-ID: <132966.c894606602@nixpkgs.nixlore.dev>
In-Reply-To: <132966@nixpkgs.nixlore.dev>
References: <132966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132966#issuecomment-894606602
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132966` at 7f3755e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- blueman

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/bluetooth/blueman/default.nix:4:88:
```
  |
4 | , networkmanager, withPulseAudio ? config.pulseaudio or stdenv.isLinux, libpulseaudio, fetchpatch }:
  |                                                                                        ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/bluetooth/blueman/default.nix:54:5:
```
   |
54 |     license = licenses.gpl3;
   |     ^
```
