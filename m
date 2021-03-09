From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: 7.8.2 -> 7.9.0
Date: Tue, 09 Mar 2021 17:01:39 +0000
Message-ID: <115536.c794166118@nixpkgs.nixlore.dev>
In-Reply-To: <115536@nixpkgs.nixlore.dev>
References: <115536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115536#issuecomment-794166118
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115536` at 2d632d08 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- saga <https://gist.github.com/3dfaa9ac2e1a060230d9bc470e2183b3>

  1 suggestion:

- warning: unused-argument

Unused argument: `hdf4`.
Near pkgs/applications/gis/saga/default.nix:23:3:
```
   |
23 | , hdf4
   |   ^
```
