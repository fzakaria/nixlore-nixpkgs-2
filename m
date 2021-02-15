From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: add compute capabilities for CUDA 11
Date: Mon, 15 Feb 2021 16:48:05 +0000
Message-ID: <113207.c779341294@nixpkgs.nixlore.dev>
In-Reply-To: <113207@nixpkgs.nixlore.dev>
References: <113207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113207#issuecomment-779341294
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113207` at 9e5af7c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.pytorchWithCuda

  2 packages failed to build:

- python37Packages.pytorchWithCuda <https://gist.github.com/fbbfd2496b5beb09ca4ac62ed9f108af>
- python38Packages.pytorchWithCuda <https://gist.github.com/82c64a16600398bd8fbaa25d8b38a88f>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pytorch/default.nix:1:33:
```
  |
1 | { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
  |                                 ^
```
