From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.path.removePrefix`: init
Date: Thu, 15 Jun 2023 22:31:33 +0000
Message-ID: <238013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238013
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds a new function to `lib.path`:
- `lib.path.removePrefix`: Remove the first path as a component-wise prefix from the second path.
  ```nix
  removePrefix /foo /foo/bar/baz
  -> "./bar/baz"
  ```

Originally split off from #210423, but changed after reconsideration [here](https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1195770439). Part of the [path library effort](https://github.com/NixOS/nixpkgs/issues/210426).

~~Depends on https://github.com/NixOS/nixpkgs/pull/237610~~ now merged

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done

- [x] docs
- [x] tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238013
base-commit: 8989fa457974739b7842c8432f4d8b156bfdabe4
