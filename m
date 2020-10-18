From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Implement splitString using builtins.split
Date: Sun, 18 Oct 2020 10:31:40 +0000
Message-ID: <100953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100953
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`splitString` was slow and crashed on large strings, but it is still used over a hundred times in nixpkgs. Previously mentioned in:

- https://github.com/NixOS/nix/issues/4147
- https://github.com/NixOS/nixpkgs/pull/69345
- https://github.com/NixOS/nixpkgs/issues/68951

###### Things done

- [x] Ran `nix-instantiate --eval --strict lib/tests/misc.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100953
base-commit: 8c581aaebe87315299ad42f9f402230f14f7b306
