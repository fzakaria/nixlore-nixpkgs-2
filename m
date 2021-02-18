From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-utils: 3.4.1 -> 3.5
Date: Thu, 18 Feb 2021 17:03:21 +0000
Message-ID: <113611.c781492118@nixpkgs.nixlore.dev>
In-Reply-To: <113611@nixpkgs.nixlore.dev>
References: <113611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113611#issuecomment-781492118
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113611` at 5308b4a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.sqlite-utils <https://gist.github.com/76703c7338d6a8749661a76cd8b99ba8>
- sqlite-utils <https://gist.github.com/753057a1ea0099c1508f48b00f3cbf00> (python38Packages.sqlite-utils)
- python39Packages.sqlite-utils <https://gist.github.com/d6822cd2b84ff5701471498ae73e2361>

  1 suggestion:

- warning: unused-argument

Unused argument: `sqlite`.
Near pkgs/development/python-modules/sqlite-utils/default.nix:13:3:
```
   |
13 | , sqlite
   |   ^
```
