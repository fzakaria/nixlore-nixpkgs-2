From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unetbootin: use libsForQt5.callPackage
Date: Thu, 12 Aug 2021 03:34:37 +0000
Message-ID: <133520.c897323006@nixpkgs.nixlore.dev>
In-Reply-To: <133520@nixpkgs.nixlore.dev>
References: <133520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133520#issuecomment-897323006
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133520` at 933547c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- unetbootin

  1 suggestion:

- warning: unused-argument

Unused argument: `libsForQt5`.
Near pkgs/tools/cd-dvd/unetbootin/default.nix:5:3:
```
  |
5 | , libsForQt5
  |   ^
```
