From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: 2.1.1 -> 2.1.2
Date: Tue, 18 May 2021 20:56:47 +0000
Message-ID: <123574.c843557695@nixpkgs.nixlore.dev>
In-Reply-To: <123574@nixpkgs.nixlore.dev>
References: <123574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123574#issuecomment-843557695
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123574` at 34bb81e9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- koka
- tests.trivial

  6 suggestions:

- warning: unused-argument

Unused argument: `hspec`.
Near pkgs/development/compilers/koka/default.nix:3:31:
```
  |
3 | , filepath, haskeline, hpack, hspec, hspec-core, json, lib, mtl
  |                               ^
```
- warning: unused-argument

Unused argument: `hspec-core`.
Near pkgs/development/compilers/koka/default.nix:3:38:
```
  |
3 | , filepath, haskeline, hpack, hspec, hspec-core, json, lib, mtl
  |                                      ^
```
- warning: unused-argument

Unused argument: `extra`.
Near pkgs/development/compilers/koka/default.nix:2:63:
```
  |
2 | , alex, array, base, bytestring, cond, containers, directory, extra
  |                                                               ^
```
- warning: unused-argument

Unused argument: `json`.
Near pkgs/development/compilers/koka/default.nix:3:50:
```
  |
3 | , filepath, haskeline, hpack, hspec, hspec-core, json, lib, mtl
  |                                                  ^
```
- warning: unused-argument

Unused argument: `filepath`.
Near pkgs/development/compilers/koka/default.nix:3:3:
```
  |
3 | , filepath, haskeline, hpack, hspec, hspec-core, json, lib, mtl
  |   ^
```
- warning: unused-argument

Unused argument: `regex-compat`.
Near pkgs/development/compilers/koka/default.nix:4:20:
```
  |
4 | , parsec, process, regex-compat, text, time }:
  |                    ^
```
