From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/earlyoom: bring the module up to date
Date: Fri, 11 Mar 2022 11:17:23 +0000
Message-ID: <163663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163663
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes deprecated option `ignoreOOMScoreAdjust`, introduces `killHook` as a replacement for `notificationsCommand`, and adds an `extraArgs` option for things not covered by the module.

Fixes #132783
Fixes #83504

Untested.

My example `killHook` script sucks, suggestions welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163663
base-commit: b4c2ffaffa600ffce2121e21f65641ec92955781
