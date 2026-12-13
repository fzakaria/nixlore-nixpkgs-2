From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.dicomtk: fix missing sysdep
Date: Sun, 13 Dec 2026 20:33:21 +0000
Message-ID: <602008.patch.8daab8865eb6@nixpkgs.nixlore.dev>
In-Reply-To: <602008@nixpkgs.nixlore.dev>
References: <602008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602008/commits/8daab8865eb679d66a28d0675ba707df738c0622
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a883678caaf2..dca8c4d6cd49 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1561,6 +1561,7 @@ let
       libjpeg
       zlib
     ];
+    dicomtk = [ pkgs.zlib ];
     diffHic = with pkgs; [
       xz
       bzip2
