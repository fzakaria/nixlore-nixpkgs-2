From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squash! lnch: init at 2017-02-16
Date: Sat, 23 May 2020 22:19:59 +0000
Message-ID: <88722.patch.d453aea06598@nixpkgs.nixlore.dev>
In-Reply-To: <88722@nixpkgs.nixlore.dev>
References: <88722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88722/commits/d453aea06598c1c84b9fa2d79b0672317e6400d6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lnch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/lnch/default.nix b/pkgs/tools/misc/lnch/default.nix
index 56372f5c0274..4d9324af1807 100644
--- a/pkgs/tools/misc/lnch/default.nix
+++ b/pkgs/tools/misc/lnch/default.nix
@@ -14,7 +14,7 @@ buildGoPackage rec {
   };
 
   meta = with stdenv.lib; {
-    homepage = "https://github.com/mitchellh/gox";
+    homepage = "https://github.com/oem/lnch";
     description = "A small go app that launches a process and moves it out of the process group";
     platforms = platforms.all;
     license = licenses.publicDomain; # really I don't know
