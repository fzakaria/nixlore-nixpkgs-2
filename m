From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Fix Darwin native stdenv
Date: Wed, 30 Dec 2020 21:38:07 +0000
Message-ID: <107995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107995
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we are not quite ready on https://github.com/NixOS/nixpkgs/pull/105026, I wanted to look into getting native darwin stdenv working again. There were quite a few evaluation errors which needed to be fixed.

In testing, I installed coreutils-8.32 and bash-5.1 in /usr/local.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107995
base-commit: 9b78f36021b3530773c4a2136c26862d32aef3f6
