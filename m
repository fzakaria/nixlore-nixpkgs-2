From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] xz
Date: Tue, 12 Sep 2023 18:29:10 +0000
Message-ID: <254801.patch.5dacb9f95ca9@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/5dacb9f95ca9db0a9d872471b9b273f3412916f6
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index c3423bae5d1c..534606df9177 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -6,7 +6,7 @@ let
   '');
   static = import ./static.nix { inherit stdenvAdapters pkgs; };
 in
-  tar-all "${system}-bootstrap-files.tar.gz" ([
+  tar-all "${system}-bootstrap-files.tar.xz" ([
     static.patchelf
   ] ++ (with pkgs; [
     bash
