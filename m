From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 14:23:52 +0000
Message-ID: <244358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Creates a new function:
- `lib.path.splitRoot :: Path -> { root :: Path, subpath :: String }`: Split a path into its parts.
  ```nix
  lib.path.splitRoot /foo/bar
  -> { root = /.; subpath = "./foo/bar"; }
  ```

This is part of the [path library effort](https://github.com/NixOS/nixpkgs/issues/210426) and needed for the implementation of [file set combinators](https://github.com/NixOS/nixpkgs/pull/222981).

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done
- [x] Tests
- [x] Docs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244358
base-commit: bd74cdfb2ee4ce159aaddcae4d11d06c89745b18
