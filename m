From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libe57format: 2.1 -> 2.2.0
Date: Tue, 31 Aug 2021 04:20:52 +0000
Message-ID: <136236.c908886610@nixpkgs.nixlore.dev>
In-Reply-To: <136236@nixpkgs.nixlore.dev>
References: <136236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136236#issuecomment-908886610
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136236` at 2a886d32 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cloudcompare
- libe57format
- pdal

  2 suggestions:

- warning: unused-argument

Unused argument: `dos2unix`.
Near pkgs/development/libraries/libe57format/default.nix:9:3:
```
  |
9 |   dos2unix,
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libe57format/default.nix:10:3:
```
   |
10 |   fetchpatch,
   |   ^
```
--------

Result of `nixpkgs-review pr 136236` at 2a886d32 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cloudcompare
- libe57format
- pdal
