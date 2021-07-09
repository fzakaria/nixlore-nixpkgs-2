From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko Matrix client with with Spaces support
Date: Fri, 09 Jul 2021 07:44:02 +0000
Message-ID: <129715.c876986081@nixpkgs.nixlore.dev>
In-Reply-To: <129715@nixpkgs.nixlore.dev>
References: <129715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129715#issuecomment-876986081
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129715` at 27e470bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- coeurl
- mtxclient
- nheko

--------

Result of `nixpkgs-review pr 129715` at 27e470bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- coeurl
- mtxclient
- nheko

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/mtxclient/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/coeurl/default.nix:48:3:
```
   |
48 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/instant-messengers/nheko/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `cmake`.
Near pkgs/development/libraries/coeurl/default.nix:1:3:
```
  |
1 | { cmake
  |   ^
```
