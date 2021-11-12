From: "Robbert Gurdeep Singh" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud22: 22.2.1 -> 22.2.2
Date: Fri, 12 Nov 2021 12:14:48 +0000
Message-ID: <145624.patch.c1e3c2783b16@nixpkgs.nixlore.dev>
In-Reply-To: <145624@nixpkgs.nixlore.dev>
References: <145624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145624/commits/c1e3c2783b16c5d308d33ccfd31da51d485a2611
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes a fix for a preformance regression:
https://github.com/nextcloud/server/pull/29682

(cherry picked from commit 95ca86f925f578d80b2fc6d6ea559456e0ab1bf1)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 7bed7c0b780d..255f21c599f8 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -65,8 +65,8 @@ in {
   };
 
   nextcloud22 = generic {
-    version = "22.2.1";
-    sha256 = "sha256-0BtQt7siUYGiEVGkUYmd0gjfccq4kIhCVaOTR9frvys=";
+    version = "22.2.2";
+    sha256 = "sha256-lDvn29N19Lhm3P2YIVM/85vr/U07qR+M8TkF/D/GTfA=";
   };
   # tip: get she sha with:
   # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
