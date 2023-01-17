From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud25: 25.0.2 -> 25.0.3
Date: Tue, 17 Jan 2023 21:34:28 +0000
Message-ID: <211289.patch.7f7ba60bf570@nixpkgs.nixlore.dev>
In-Reply-To: <211289@nixpkgs.nixlore.dev>
References: <211289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211289/commits/7f7ba60bf5709270e0063fa28f0f86a38a1c46b1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nextcloud.com/changelog/#latest25
(cherry picked from commit ff2fd5b4d8c5eb8084126b8b10121f8577c3cd8b)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index a012e56209c0..5706a40a5925 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -55,8 +55,8 @@ in {
   };
 
   nextcloud25 = generic {
-    version = "25.0.2";
-    sha256 = "d6ab40faa108937bda42395f570ff111f4c97343b55be1420024da3177e37d59";
+    version = "25.0.3";
+    sha256 = "4b2b1423736ef92469096fe24f61c24cad87a34e07c1c7a81b385d3ea25c00ec";
   };
 
   # tip: get the sha with:
