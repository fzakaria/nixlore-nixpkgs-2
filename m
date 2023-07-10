From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Mon, 10 Jul 2023 19:21:03 +0000
Message-ID: <242695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds a new function:
- `lib.path.subpath.components`: Split a subpath into its path component strings.
  ```nix
  subpath.components "./foo//bar/./baz/"
  -> [ "foo" "bar" "baz" ]
  ```

Partly motivated by feedback in https://github.com/NixOS/nixpkgs/pull/238013. This is also part of the [path library effort](https://github.com/NixOS/nixpkgs/issues/210426).

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done
- [x] Documentation
- [x] Tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/242695
base-commit: bd74cdfb2ee4ce159aaddcae4d11d06c89745b18
