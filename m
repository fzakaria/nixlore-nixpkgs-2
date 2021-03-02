From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pothos: init at 0.7.1
Date: Tue, 02 Mar 2021 18:22:02 +0000
Message-ID: <114866.c789113062@nixpkgs.nixlore.dev>
In-Reply-To: <114866@nixpkgs.nixlore.dev>
References: <114866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114866#issuecomment-789113062
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114866` at 7f838473 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pothos <https://gist.github.com/657a05df406ab3c7e7e00ff56aa2092e>

  2 suggestions:

- warning: unused-argument

Unused argument: `makeDesktopItem`.
Near pkgs/applications/radio/pothos/default.nix:4:3:
```
  |
4 | , makeDesktopItem
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/radio/pothos/default.nix:1:8:
```
  |
1 | { lib, stdenv
  |        ^
```
--------

Result of `nixpkgs-review pr 114866` at 7f838473 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pothos <https://gist.github.com/5b1b348f1189057e03a45b1542fce865>

  2 suggestions:

- warning: unused-argument

Unused argument: `makeDesktopItem`.
Near pkgs/applications/radio/pothos/default.nix:4:3:
```
  |
4 | , makeDesktopItem
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/radio/pothos/default.nix:1:8:
```
  |
1 | { lib, stdenv
  |        ^
```
