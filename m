From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.path.subpath.join: init
Date: Wed, 04 Jan 2023 22:23:57 +0000
Message-ID: <209099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This function can be used to safely join subpaths together, a bit like `concatStringsSep "/"`, but safer. Relates to other work in [the path library effort](https://github.com/NixOS/nixpkgs/issues/210426).

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done

- [x] Wrote documentation
- [x] Added and ran tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209099
base-commit: e9be28ebacfd89a9123d3cc716493fd73479790e
