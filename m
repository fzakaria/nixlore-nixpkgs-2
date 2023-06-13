From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.path.hasPrefix`: init
Date: Tue, 13 Jun 2023 18:43:36 +0000
Message-ID: <237610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237610
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds a function to `lib.path`:
- `lib.path.hasPrefix :: Path -> Path -> Bool`: Whether the first path is a prefix of the second path:
  ```nix
  lib.path.hasPrefix ./. ./lib
  -> true
  ```

This is split off from #210423, relating to other work in [the path library effort](https://github.com/NixOS/nixpkgs/issues/210426).

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done
- [x] Wrote docs
- [x] Wrote tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237610
base-commit: 95c729c030b3011c5c89107ac9fa30f7249135fe
