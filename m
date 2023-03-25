From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] identity: fix meta.description order
Date: Sat, 25 Mar 2023 10:37:10 +0000
Message-ID: <223048.patch.89c1b3c5a7dd@nixpkgs.nixlore.dev>
In-Reply-To: <223048@nixpkgs.nixlore.dev>
References: <223048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223048/commits/89c1b3c5a7dd82c0ccc77768a1e353ceb8679ddf
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/identity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/identity/default.nix b/pkgs/applications/graphics/identity/default.nix
index 8de9cf8fe8ca..ba459d5551a5 100644
--- a/pkgs/applications/graphics/identity/default.nix
+++ b/pkgs/applications/graphics/identity/default.nix
@@ -60,8 +60,8 @@ stdenv.mkDerivation rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://gitlab.gnome.org/YaLTeR/identity";
     description = "A program for comparing multiple versions of an image or video";
+    homepage = "https://gitlab.gnome.org/YaLTeR/identity";
     maintainers = [ lib.maintainers.paveloom ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
