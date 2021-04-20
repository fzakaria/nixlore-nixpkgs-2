From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] init: lib/flake
Date: Tue, 20 Apr 2021 18:00:59 +0000
Message-ID: <119967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A subflake that can be indidividually accessed without also providing
an interface to the whole of nixpkgs.

Usage:
```
inputs.nixpkgs-lib.url = "github:NixOS/nixpkgs?dir=lib"
```

###### Motivation for this change
https://discourse.nixos.org/t/cheaper-nixpkgs-lib-for-flake-users/12444?u=blaggacao

> - Some projects choose to not depend on `nixpkgs` for a variety of reasons.
> 
> - Such projects often re-implement library function just to work around that restriction.

This change gives such projects a conceptually clean way to depend on nixpkgs library functions without depending on nixpkgs itself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119967
base-commit: 56d46af5d0a7746cf85351536238c1cb0f32a844
