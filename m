From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: 0.1.10 -> 0.2.0
Date: Thu, 18 Mar 2021 22:30:41 +0000
Message-ID: <116785.c802352397@nixpkgs.nixlore.dev>
In-Reply-To: <116785@nixpkgs.nixlore.dev>
References: <116785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116785#issuecomment-802352397
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116785` at ffcfecb3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build (new failures):

- gitlab <https://gist.github.com/497476ce4592cbf0303b6b98184ebe4a>
- gitlab-ee <https://gist.github.com/c5d66d5ab2316a12b793f3a36d9c1355>

--------

Result of `nixpkgs-review pr 116785` at 2024293f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sqlint

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/sqlint/default.nix:1:20:
```
  |
1 | { lib, bundlerApp, fetchurl, bundlerUpdateScript }:
  |                    ^
```
