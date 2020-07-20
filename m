From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ios-deploy: move out of nodePackages
Date: Mon, 20 Jul 2020 15:52:26 +0000
Message-ID: <93541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93541
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn’t need nodePackages to work, so we can move it to
pkgs/os-specific/darwin. Note that it still requires xcodebuild to
work.

Also, the one in nodePackages was broken. This fixes that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93541
base-commit: b78ffda2b5bc5ee08196980c6fbb9b7985df12d4
