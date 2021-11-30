From: "philipp" <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud21: 21.0.5 -> 21.0.7
Date: Tue, 30 Nov 2021 21:41:41 +0000
Message-ID: <148077.patch.4f4a4e186679@nixpkgs.nixlore.dev>
In-Reply-To: <148077@nixpkgs.nixlore.dev>
References: <148077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148077/commits/4f4a4e1866796759b9d7deed3b623403370a0f7e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5a27cef4bb1d99b1e7bc61c07f84b6f4f2a383b)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 881a1a391c4e..dfe7c3e0bf37 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -60,8 +60,8 @@ in {
   };
 
   nextcloud21 = generic {
-    version = "21.0.5";
-    sha256 = "1q46h480kn97k7h3xm7r5gsa8l3f0kfiicapi46sh0p39pbjbyhv";
+    version = "21.0.7";
+    sha256 = "sha256-WZMhWW613q5c6grR/dzVSCKJKru7XPtRoxgBhi8VE7c=";
   };
 
   nextcloud22 = generic {
