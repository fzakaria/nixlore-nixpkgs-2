From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tld: fix on darwin
Date: Sat, 08 May 2021 00:25:35 +0000
Message-ID: <122122.c834896743@nixpkgs.nixlore.dev>
In-Reply-To: <122122@nixpkgs.nixlore.dev>
References: <122122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122122#issuecomment-834896743
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122122` at 0b4a3554 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- dnstwist
- photon
- python38Packages.tld
- python39Packages.tld
- wapiti

  1 suggestion:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/tld/default.nix:8:3:
```
  |
8 | , six
  |   ^
```
--------

Result of `nixpkgs-review pr 122122` at 0b4a3554 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- dnstwist
- photon
- python38Packages.tld
- python39Packages.tld
- wapiti

  1 suggestion:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/tld/default.nix:8:3:
```
  |
8 | , six
  |   ^
```
