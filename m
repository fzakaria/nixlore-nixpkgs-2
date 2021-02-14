From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-facebook: 1.2.1 -> 1.2.2
Date: Sun, 14 Feb 2021 00:26:48 +0000
Message-ID: <113059.c778698789@nixpkgs.nixlore.dev>
In-Reply-To: <113059@nixpkgs.nixlore.dev>
References: <113059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113059#issuecomment-778698789
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113059` at 5c98b4f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bitlbee-facebook <https://gist.github.com/4ae76bde643b9991848bba4fb42b01ac>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix:24:3:
```
   |
24 |   meta = {
   |   ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix:1:83:
```
  |
1 | { lib, fetchFromGitHub, stdenv, bitlbee, autoconf, automake, libtool, pkg-config, glib, json-glib }:
  |                                                                                   ^
```
