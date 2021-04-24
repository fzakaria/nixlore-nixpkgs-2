From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: 2.2.0 -> 2.3.1
Date: Sat, 24 Apr 2021 12:20:20 +0000
Message-ID: <120519.c826084663@nixpkgs.nixlore.dev>
In-Reply-To: <120519@nixpkgs.nixlore.dev>
References: <120519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120519#issuecomment-826084663
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120519` at 8e3a5744 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- binwalk (python38Packages.binwalk)
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/binwalk/default.nix:52:3:
```
   |
52 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 120519` at 7d924d6d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- binwalk (python38Packages.binwalk)
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full
