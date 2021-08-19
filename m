From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdk: 21.04 -> 21.07
Date: Thu, 19 Aug 2021 04:01:30 +0000
Message-ID: <134588.c901590875@nixpkgs.nixlore.dev>
In-Reply-To: <134588@nixpkgs.nixlore.dev>
References: <134588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134588#issuecomment-901590875
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134588` at ba1dce6a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spdk

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/libraries/spdk/default.nix:2:3:
```
  |
2 | , fetchurl
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/spdk/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
