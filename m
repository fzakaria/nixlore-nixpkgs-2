From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal to split coq into coqide, coq
Date: Sat, 15 May 2021 12:48:21 +0000
Message-ID: <123105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123105
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coq` should be split into separate packages `coqide` and `coq`. At the moment, passing `buildIde = false` to `pkgs/applications/science/logic/coq/default.nix` causes a rebuild, which is unnecessary. As a contrast, the situation on OPAM is that `coqide` and `coq` can be built independently.

This would also help reduce unnecessary building of GUI components in Coq libraries.

Pinging @CohenCyril @vbgl @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123105
