From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 4.3 -> 4.4
Date: Tue, 24 Aug 2021 21:51:18 +0000
Message-ID: <135527.c905000885@nixpkgs.nixlore.dev>
In-Reply-To: <135527@nixpkgs.nixlore.dev>
References: <135527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135527#issuecomment-905000885
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135527` at 3b0b2d87 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ccache
- ccacheStdenv
- ccacheWrapper

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/misc/ccache/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 135527` at b2210a9f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ccache
- ccacheStdenv
