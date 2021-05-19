From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmolcas: 20.10 -> 21.02
Date: Wed, 19 May 2021 11:29:55 +0000
Message-ID: <123667.c844013231@nixpkgs.nixlore.dev>
In-Reply-To: <123667@nixpkgs.nixlore.dev>
References: <123667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123667#issuecomment-844013231
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123667` at 7570f11d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- openmolcas
- tests.trivial

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/science/chemistry/openmolcas/default.nix:4:16:
```
  |
4 | , makeWrapper, fetchpatch
  |                ^
```
