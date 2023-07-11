From: "Joshua Campbell" <me@joshuadcampbell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: resolving payload request error
Date: Tue, 11 Jul 2023 02:15:58 +0000
Message-ID: <242751.patch.391eaa6e7106@nixpkgs.nixlore.dev>
In-Reply-To: <242751@nixpkgs.nixlore.dev>
References: <242751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242751/commits/391eaa6e7106c0e91e77073a1496b8548b68438b
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/davinci-resolve/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 459208f411cc..793d407a59cb 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -74,6 +74,7 @@ let
             "email" = "someone@nixos.org";
             "phone" = "+31 71 452 5670";
             "country" = "nl";
+            "street" = "Kroonstraat 50";
             "state" = "Province of Utrecht";
             "city" = "Utrecht";
             "product" = "DaVinci Resolve";
