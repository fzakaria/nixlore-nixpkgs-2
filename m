From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustracer: 2.1.40 -> 2.1.44
Date: Fri, 07 May 2021 20:31:59 +0000
Message-ID: <122093.c834756030@nixpkgs.nixlore.dev>
In-Reply-To: <122093@nixpkgs.nixlore.dev>
References: <122093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122093#issuecomment-834756030
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122093` at a2e082d2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rustracer

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/development/tools/rust/racer/default.nix:27:3:
```
   |
27 |   checkFlags = [
   |   ^
```
- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/development/tools/rust/racer/default.nix:1:60:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, makeWrapper, substituteAll, Security }:
  |                                                            ^
```
--------

Result of `nixpkgs-review pr 122093` at a2e082d2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rustracer

  2 suggestions:

- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/development/tools/rust/racer/default.nix:1:60:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, makeWrapper, substituteAll, Security }:
  |                                                            ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/development/tools/rust/racer/default.nix:27:3:
```
   |
27 |   checkFlags = [
   |   ^
```
