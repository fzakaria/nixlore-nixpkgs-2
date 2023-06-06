From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vencord: allow building Discord scripts
Date: Tue, 06 Jun 2023 08:57:06 +0000
Message-ID: <236237.patch.4ff0bdf2160b@nixpkgs.nixlore.dev>
In-Reply-To: <236237@nixpkgs.nixlore.dev>
References: <236237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236237/commits/4ff0bdf2160bd794626306e5155055814d75fb17
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vencord can be built in two different ways. Either as a web-extension,
or as a set of scripts to be injected into Discord Desktop.

Allow to select between these two modes using a parameter and expose
both variants as top-level packages.

This also renames vencord-web-extension to vencord.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 0180896459796c89b8ca805f2d56fc49d074e926)
---
 pkgs/misc/vencord-web-extension/default.nix   |   60 -
 .../vencord-web-extension/package-lock.json   | 4983 -----------------
 .../vencord-web-extension/replace-git.patch   |   26 -
 pkgs/misc/vencord/default.nix                 |   63 +
 pkgs/misc/vencord/package-lock.json           | 4983 +++++++++++++++++
 pkgs/misc/vencord/replace-git.patch           |   26 +
 pkgs/top-level/all-packages.nix               |    4 +-
 7 files changed, 5075 insertions(+), 5070 deletions(-)
 delete mode 100644 pkgs/misc/vencord-web-extension/default.nix
 delete mode 100644 pkgs/misc/vencord-web-extension/package-lock.json
 delete mode 100644 pkgs/misc/vencord-web-extension/replace-git.patch
 create mode 100644 pkgs/misc/vencord/default.nix
 create mode 100644 pkgs/misc/vencord/package-lock.json
 create mode 100644 pkgs/misc/vencord/replace-git.patch

[nixlore: this patch is 446885 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/misc/vencord-web-extension/default.nix b/pkgs/misc/vencord-web-extension/default.nix
diff --git a/pkgs/misc/vencord-web-extension/package-lock.json b/pkgs/misc/vencord-web-extension/package-lock.json
diff --git a/pkgs/misc/vencord-web-extension/replace-git.patch b/pkgs/misc/vencord-web-extension/replace-git.patch
diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
diff --git a/pkgs/misc/vencord/package-lock.json b/pkgs/misc/vencord/package-lock.json
diff --git a/pkgs/misc/vencord/replace-git.patch b/pkgs/misc/vencord/replace-git.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4ff0bdf2160bd794626306e5155055814d75fb17.patch
