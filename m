From: "shadyalfred" <shadyalfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix to apply the selected flavour and accent
Date: Thu, 05 Oct 2023 16:20:42 +0000
Message-ID: <259213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259213
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell script checks for strings that start with an uppercase letter https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/data/themes/catppuccin-kde/install.sh#L18

---
GitHub: https://github.com/NixOS/nixpkgs/pull/259213
base-commit: 679cadfdfed2b90311a247b2d6ef6dfd3d6cab73
