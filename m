From: "philipp" <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud21: 21.0.5 -> 21.0.7
Date: Tue, 30 Nov 2021 10:38:15 +0000
Message-ID: <148002.patch.b5a27cef4bb1@nixpkgs.nixlore.dev>
In-Reply-To: <148002@nixpkgs.nixlore.dev>
References: <148002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148002/commits/b5a27cef4bb1d99b1e7bc61c07f84b6f4f2a383b
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 0b7fb6f50fe7..348ffa0e37e0 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -46,8 +46,8 @@ in {
   '';
 
   nextcloud21 = generic {
-    version = "21.0.5";
-    sha256 = "1q46h480kn97k7h3xm7r5gsa8l3f0kfiicapi46sh0p39pbjbyhv";
+    version = "21.0.7";
+    sha256 = "sha256-WZMhWW613q5c6grR/dzVSCKJKru7XPtRoxgBhi8VE7c=";
   };
 
   nextcloud22 = generic {
