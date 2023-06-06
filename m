From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vencord-web-extension: init at 1.1.6
Date: Tue, 06 Jun 2023 08:57:05 +0000
Message-ID: <236237.patch.3300946810a8@nixpkgs.nixlore.dev>
In-Reply-To: <236237@nixpkgs.nixlore.dev>
References: <236237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236237/commits/3300946810a84e123f50688fd57f9b8bc451b41b
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vencord-web-extension was previously a part of webcord (to build
webcord-vencord). As we want to use this for Discord as well, move it to
a top-level package.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 14a00b2d20fa78f10f4d72df336454c8cd18ef21)
---
 .../webcord/webcord-vencord/default.nix       |    4 +-
 .../vencord-web-extension/default.nix         |   60 -
 .../vencord-web-extension/package-lock.json   | 4983 -----------------
 .../vencord-web-extension/replace-git.patch   |   26 -
 pkgs/misc/vencord-web-extension/default.nix   |   60 +
 .../vencord-web-extension/package-lock.json   | 4983 +++++++++++++++++
 .../vencord-web-extension/replace-git.patch   |   26 +
 pkgs/top-level/all-packages.nix               |    2 +
 8 files changed, 5073 insertions(+), 5071 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/default.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/package-lock.json
 delete mode 100644 pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/replace-git.patch
 create mode 100644 pkgs/misc/vencord-web-extension/default.nix
 create mode 100644 pkgs/misc/vencord-web-extension/package-lock.json
 create mode 100644 pkgs/misc/vencord-web-extension/replace-git.patch

[nixlore: this patch is 448218 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/package-lock.json b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/package-lock.json
diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/replace-git.patch b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/replace-git.patch
diff --git a/pkgs/misc/vencord-web-extension/default.nix b/pkgs/misc/vencord-web-extension/default.nix
diff --git a/pkgs/misc/vencord-web-extension/package-lock.json b/pkgs/misc/vencord-web-extension/package-lock.json
diff --git a/pkgs/misc/vencord-web-extension/replace-git.patch b/pkgs/misc/vencord-web-extension/replace-git.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3300946810a84e123f50688fd57f9b8bc451b41b.patch
