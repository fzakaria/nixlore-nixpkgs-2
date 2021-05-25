From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.frozenlist: init at 1.1.1, python3Packages.aiosignal: init at 1.1.1
Date: Tue, 25 May 2021 16:29:33 +0000
Message-ID: <124397.c848026173@nixpkgs.nixlore.dev>
In-Reply-To: <124397@nixpkgs.nixlore.dev>
References: <124397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124397#issuecomment-848026173
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124397` at dede690e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.aiosignal
- python38Packages.frozenlist
- python39Packages.aiosignal
- python39Packages.frozenlist

  1 suggestion:

- warning: unused-argument

Unused argument: `cython`.
Near pkgs/development/python-modules/aiosignal/default.nix:3:3:
```
  |
3 | , cython
  |   ^
```
--------

Result of `nixpkgs-review pr 124397` at 0ddb62fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.aiosignal
- python38Packages.frozenlist
- python39Packages.aiosignal
- python39Packages.frozenlist
