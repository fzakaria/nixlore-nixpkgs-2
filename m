From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages: fix eval
Date: Fri, 11 Mar 2022 14:08:53 +0000
Message-ID: <163672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163672
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove use of aliases so that eval succeeds with allowAliases = false

See https://github.com/NixOS/nixpkgs/pull/158623

https://github.com/NixOS/nixpkgs/blob/0975400071e33a293d5bdfcb9b429d77370879db/pkgs/top-level/aliases.nix#L616

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163672
base-commit: 0931341e558104fb6411fe44b729b0cb5ee6e90a
