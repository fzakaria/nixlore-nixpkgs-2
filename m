From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 2.2.0 -> 2.2.1
Date: Thu, 29 Apr 2021 13:11:31 +0000
Message-ID: <121152.c829225504@nixpkgs.nixlore.dev>
In-Reply-To: <121152@nixpkgs.nixlore.dev>
References: <121152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121152#issuecomment-829225504
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121152` at 9a23bd7d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qutebrowser

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/browsers/qutebrowser/default.nix:1:28:
```
  |
1 | { lib, fetchurl, fetchzip, fetchpatch, python3
  |                            ^
```
--------

Result of `nixpkgs-review pr 121152` at 9a23bd7d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qutebrowser

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/browsers/qutebrowser/default.nix:1:28:
```
  |
1 | { lib, fetchurl, fetchzip, fetchpatch, python3
  |                            ^
```
