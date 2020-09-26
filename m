From: =?utf-8?q?Sol=C3=A8ne_Rapenne?= <solene@perso.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sacc: 1.01 -> 1.02
Date: Sat, 26 Sep 2020 11:18:25 +0000
Message-ID: <98850.patch.cd0b6314e7db@nixpkgs.nixlore.dev>
In-Reply-To: <98850@nixpkgs.nixlore.dev>
References: <98850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98850/commits/cd0b6314e7db6d72cbdf6185b5250985dfe4110c
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gopher/sacc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/gopher/sacc/default.nix b/pkgs/applications/networking/gopher/sacc/default.nix
index 71726056a554..b12e53284f23 100644
--- a/pkgs/applications/networking/gopher/sacc/default.nix
+++ b/pkgs/applications/networking/gopher/sacc/default.nix
@@ -4,7 +4,7 @@
 
 stdenv.mkDerivation rec {
   pname = "sacc";
-  version = "1.01";
+  version = "1.02";
 
   src = fetchgit {
     url = "git://bitreich.org/sacc";
