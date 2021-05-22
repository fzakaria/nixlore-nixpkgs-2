From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] plausible: platforms.{linux -> unix}
Date: Sat, 22 May 2021 18:24:19 +0000
Message-ID: <124055.patch.4d32493689a9@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055/commits/4d32493689a93150093e217a761f7086e183e9f2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Raphael Megzari <raphael@megzari.com>
---
 pkgs/servers/web-apps/plausible/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index c2de1ae98816..1fb37dc7ee03 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -86,6 +86,6 @@ in beamPackages.mixRelease {
     homepage = "https://plausible.io/";
     description = " Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics.";
     maintainers = with maintainers; [ ma27 ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
