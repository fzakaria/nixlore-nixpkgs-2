From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spandsp: refactor
Date: Sun, 26 Feb 2023 17:37:39 +0000
Message-ID: <218480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218480
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes (to avoid merge conflict):

- https://github.com/NixOS/nixpkgs/pull/218477
- https://github.com/NixOS/nixpkgs/pull/218478

###### Description of changes

The `spandsp` derivation has the clauses in the wrong order     (e.g. `makeFlags` before `configureFlags`) which makes it hard to    understand.

This commit fixes the clause order, factors out `common.nix` from    the two versions of spandsp, and also tries to normalize the coding    style.

CC: @SuperSandro2000 for review

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218480
base-commit: 6b5a531bc46c24a714535684ba856e2e5394bb69
