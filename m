From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.path.append: init
Date: Tue, 03 Jan 2023 14:57:41 +0000
Message-ID: <208887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This function can be used to append strings to Nix path values in a safe way, it's like `<path> + ("/" + <string>)` but safer. Relates to other work in [the path library effort](https://github.com/NixOS/nixpkgs/issues/210426).

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done

- [x] Wrote documentation
- [x] Added and ran unit tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208887
base-commit: 2a8de9e8a9cc2a6221f96b89d018b7d866e60c0f
