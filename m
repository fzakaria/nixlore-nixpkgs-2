From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename KnightOS tools with a prefix
Date: Sat, 22 Aug 2020 10:29:31 +0000
Message-ID: <95979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95979
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time of writing there are two KnightOS related packages merged to `master`, `mkrom` and `scas`, and three others are pending PRs (#95891 #95890 #95846). Per feedback by @danieldk it may be useful to name their keys in `all-package.nix` prefixed with `knightos-`. I'll look into this after the other PRs are merged.

In addition, I think it would be good to make a new folder,`pkgs/development/tools/knightos`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95979
