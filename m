From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows: fix manual-rendering.yml
Date: Sun, 11 Sep 2022 01:24:27 +0000
Message-ID: <190736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190736
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the check command didn't set NIX_PATH, so compare-manuals.sh (which is a nix-shell script) failed.

checked that the resuting workflow runs properly on a fork that skips the cachix actions because credentials are missing there, it ran fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190736
base-commit: f81206f930d6b8929206d80070cfadd8e431a1f6
