From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libubox, ubus, uci, netifd: update
Date: Sun, 02 May 2021 23:48:13 +0000
Message-ID: <121543.c830928110@nixpkgs.nixlore.dev>
In-Reply-To: <121543@nixpkgs.nixlore.dev>
References: <121543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121543#issuecomment-830928110
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121543` at 5493a955 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- libubox
- netifd
- ubus
- uci
- uqmi

  6 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/uci/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/netifd/default.nix:19:5:
```
   |
19 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/ubus/default.nix:20:5:
```
   |
20 |     license = licenses.lgpl21;
   |     ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`cmakeFlags` cannot contain spaces, please use `cmakeFlagsArray` in Bash.

Near pkgs/development/libraries/ubus/default.nix:13:3:
```
   |
13 |   cmakeFlags = [ "-D BUILD_LUA:BOOL=OFF" ];
   |   ^
```
- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/tools/networking/netifd/default.nix:1:3:
```
  |
1 | { runCommand, lib, stdenv, cmake, fetchgit, libnl, libubox, uci, ubus, json_c, pkg-config }:
  |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`cmakeFlags` cannot contain spaces, please use `cmakeFlagsArray` in Bash.

Near pkgs/development/libraries/uci/default.nix:14:3:
```
   |
14 |   cmakeFlags = [ "-D BUILD_LUA:BOOL=OFF" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 121543` at 5493a955 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- libubox
- netifd
- ubus
- uci
- uqmi
