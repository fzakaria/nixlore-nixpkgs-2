From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 5.1.0 -> 5.1.1
Date: Tue, 22 Jun 2021 17:10:59 +0000
Message-ID: <127810.c866173093@nixpkgs.nixlore.dev>
In-Reply-To: <127810@nixpkgs.nixlore.dev>
References: <127810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127810#issuecomment-866173093
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127810` at f18a4cfd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
--------

Result of `nixpkgs-review pr 127810` at dc343089 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gdu
