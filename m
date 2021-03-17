From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fly: 7.0.0 -> 7.1.0
Date: Wed, 17 Mar 2021 12:17:57 +0000
Message-ID: <116614.c801036239@nixpkgs.nixlore.dev>
In-Reply-To: <116614@nixpkgs.nixlore.dev>
References: <116614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116614#issuecomment-801036239
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116614` at 6fdb1772 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fly <https://gist.github.com/989fce8263a4528c2b5658fc3e3d5ff5>

  1 suggestion:

- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/development/tools/continuous-integration/fly/default.nix:1:48:
```
  |
1 | { buildGoModule, fetchFromGitHub, stdenv, lib, writeText }:
  |                                                ^
```
