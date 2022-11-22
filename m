From: "Joshua Giacone" <71910145+jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Tue, 22 Nov 2022 23:32:50 +0000
Message-ID: <202449.patch.48fd7b803d77@nixpkgs.nixlore.dev>
In-Reply-To: <202449@nixpkgs.nixlore.dev>
References: <202449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202449/commits/48fd7b803d77827387b143a04e65db72400fa831
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polychromatic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index 9dc38b395ba4..d1cdc0df60c4 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -1,4 +1,4 @@
- lib
+{ lib
 , fetchFromGitHub
 , bash
 , glib
