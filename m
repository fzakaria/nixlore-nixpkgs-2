From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namecoin: nc0.20.1 -> nc0.21.1
Date: Mon, 16 Aug 2021 03:54:09 +0000
Message-ID: <134175.c899193872@nixpkgs.nixlore.dev>
In-Reply-To: <134175@nixpkgs.nixlore.dev>
References: <134175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134175#issuecomment-899193872
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134175` at 49e46c6a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- namecoin
- namecoind

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/blockchains/namecoin/default.nix:7:3:
```
  |
7 |   name = "namecoin" + toString (optional (!withGui) "d") + "-" + version;
  |   ^
```
Near pkgs/applications/blockchains/namecoin/default.nix:6:3:
```
  |
6 |   version = "nc0.21.1";
  |   ^
```
