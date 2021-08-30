From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Mon, 30 Aug 2021 23:54:47 +0000
Message-ID: <136209.c908786155@nixpkgs.nixlore.dev>
In-Reply-To: <136209@nixpkgs.nixlore.dev>
References: <136209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136209#issuecomment-908786155
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136209` at ed93a04f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.rstcheck
- python39Packages.rstcheck

  1 suggestion:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/rstcheck/default.nix:1:39:
```
  |
1 | { lib, fetchPypi, buildPythonPackage, pytest, docutils }:
  |                                       ^
```
--------

Result of `nixpkgs-review pr 136209` at ed5143fb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.rstcheck
- python39Packages.rstcheck
