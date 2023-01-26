From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Remove extra `inherit`
Date: Thu, 26 Jan 2023 21:39:48 +0000
Message-ID: <212843.patch.7e134f65b48b@nixpkgs.nixlore.dev>
In-Reply-To: <212843@nixpkgs.nixlore.dev>
References: <212843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212843/commits/7e134f65b48b835e7e98937dac615fd72020e438
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/epson-201202w/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
index f721811451c0..dc0092d340e5 100644
--- a/pkgs/misc/drivers/epson-201202w/default.nix
+++ b/pkgs/misc/drivers/epson-201202w/default.nix
@@ -4,7 +4,6 @@
     version = "1.0.0";
     filterVersion = "1.0.0";
     pname = "epson-201202w";
-    inherit version;
 
     src = fetchurl {
       # NOTE: Don't forget to update the webarchive link too!
