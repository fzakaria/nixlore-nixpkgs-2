From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.gesel: add missing sysdep
Date: Sun, 13 Dec 2026 18:07:52 +0000
Message-ID: <601954.patch.f18458164cba@nixpkgs.nixlore.dev>
In-Reply-To: <601954@nixpkgs.nixlore.dev>
References: <601954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601954/commits/f18458164cba4a3396e9a2a287dd1a92b9293909
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a883678caaf2..404ad8482334 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1614,6 +1614,7 @@ let
         libxdmcp
       ];
     gert = [ pkgs.libgit2 ];
+    gesel = [ pkgs.zlib ];
     gfilogisreg = [ pkgs.gmp ];
     ggiraph = [ pkgs.libpng ];
     git2r = [ pkgs.libgit2 ];
