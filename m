From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.fileset.difference`: init
Date: Wed, 04 Oct 2023 21:27:27 +0000
Message-ID: <259065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is another split off from the [WIP file set combinators PR](https://github.com/NixOS/nixpkgs/pull/222981). This PR adds one function:
- `lib.fileset.difference`: Subtracts the second file set from the first.
  ```nix
  # Recursively includes all files in ./. except ones under ./a/b
  lib.fileset.difference ./. ./a/b
  ```

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Documentation
- [x] Tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/259065
base-commit: 3e93e2445ab48d167d27cf0d45f684cb0a389810
