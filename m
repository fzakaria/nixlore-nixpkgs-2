From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: disable tests
Date: Sat, 24 Apr 2021 06:19:07 +0000
Message-ID: <120491.c826042680@nixpkgs.nixlore.dev>
In-Reply-To: <120491@nixpkgs.nixlore.dev>
References: <120491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120491#issuecomment-826042680
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120491` at b22752a7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gdu

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/system/gdu/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
