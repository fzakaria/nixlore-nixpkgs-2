From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-full: rename from vim_configurable
Date: Sun, 04 Dec 2022 10:26:09 +0000
Message-ID: <204438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204438
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes https://github.com/NixOS/nixpkgs/pull/145351.

The word "configurable" has [proven](https://github.com/NixOS/nixpkgs/pull/201380#discussion_r1038241962) to be confusing because it suggests user configuration, not build configuration. I think this is enough to warrant a rename.

Makes `vim_configurable` and `vimHugeX` aliases to `vim-full`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204438
base-commit: 35090c8b8b5c0a1282b2c4eab0659f643025cad3
