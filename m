From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dit: broaden platforms
Date: Tue, 17 Jan 2023 19:39:05 +0000
Message-ID: <211270.patch.ee8ae7b61018@nixpkgs.nixlore.dev>
In-Reply-To: <211270@nixpkgs.nixlore.dev>
References: <211270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211270/commits/ee8ae7b610187228dbaf4fbdfd255e700d7e3e5a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description says "Unix", and there's an explicit check for Darwin
in the package.
---
 pkgs/applications/editors/dit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/dit/default.nix b/pkgs/applications/editors/dit/default.nix
index 170019d27381..bb4a76b3dd85 100644
--- a/pkgs/applications/editors/dit/default.nix
+++ b/pkgs/applications/editors/dit/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     description = "A console text editor for Unix that you already know how to use";
     homepage = "https://hisham.hm/dit/";
     license = licenses.gpl2;
-    platforms = with platforms; linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ davidak ];
   };
 }
