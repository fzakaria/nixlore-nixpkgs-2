From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nextcloud24: fix eval
Date: Sat, 17 Jun 2023 12:19:01 +0000
Message-ID: <238252.patch.28e6dce8a336@nixpkgs.nixlore.dev>
In-Reply-To: <238252@nixpkgs.nixlore.dev>
References: <238252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238252/commits/28e6dce8a3364e33845da96ae96b3217bcaf35a6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 46b979eb0dda..1de226ed598a 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -2,6 +2,7 @@
 , nextcloud27Packages
 , nextcloud26Packages
 , nextcloud25Packages
+, nextcloud24Packages
 }:
 
 let
@@ -62,6 +63,7 @@ in {
   nextcloud24 = generic {
     version = "24.0.12";
     sha256 = "sha256-Lwk73300+vONIvOKXhHzruMnRv9K3T3xfHkLmzY5CDY=";
+    packages = nextcloud24Packages;
   };
 
   nextcloud25 = generic {
