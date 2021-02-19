From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Fri, 19 Feb 2021 13:21:03 +0000
Message-ID: <93401.rc579179848@nixpkgs.nixlore.dev>
In-Reply-To: <93401.rc578362795@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.rc578362795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r579179848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config

Sorry that was wrong. @jtojnar you have an idea what hammering did here?

mbrola:

Unused argument: `autoconf`.
Near pkgs/applications/audio/mbrola/default.nix:1:33:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                 ^
```
Unused argument: `automake`.
Near pkgs/applications/audio/mbrola/default.nix:1:43:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                           ^
```
Unused argument: `which`.
Near pkgs/applications/audio/mbrola/default.nix:1:53:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                                     ^
```
Unused argument: `libtool`.
Near pkgs/applications/audio/mbrola/default.nix:1:60:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                                            ^
```
Unused argument: `pkg-config`.
Near pkgs/applications/audio/mbrola/default.nix:1:69:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                                                     ^
```
