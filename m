From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hobbes: fix build error
Date: Fri, 21 May 2021 23:58:33 +0000
Message-ID: <123944.c846314246@nixpkgs.nixlore.dev>
In-Reply-To: <123944@nixpkgs.nixlore.dev>
References: <123944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123944#issuecomment-846314246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123944` at a156f033 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hobbes

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/hobbes/default.nix:4:3:
```
  |
4 |   name = "hobbes";
  |   ^
```
Near pkgs/development/tools/hobbes/default.nix:5:3:
```
  |
5 |   version = "unstable-2020-05-19";
  |   ^
```
