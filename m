From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] (WIP) Added pdcurses and asciiportal
Date: Fri, 30 Jul 2021 15:54:27 +0000
Message-ID: <132084.c889985460@nixpkgs.nixlore.dev>
In-Reply-To: <132084@nixpkgs.nixlore.dev>
References: <132084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132084#issuecomment-889985460
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132084` at fb0c6af9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ASCIIpOrtal

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/games/ASCIIpOrtal/default.nix:7:3:
```
  |
7 |   name = "ASCIIpOrtal";
  |   ^
```
Near pkgs/games/ASCIIpOrtal/default.nix:8:3:
```
  |
8 |   version = "1.3-beta8";
  |   ^
```
