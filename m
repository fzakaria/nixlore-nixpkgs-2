From: "Mert Akengin" <5755154+spacelatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Update pkgs/tools/networking/openfortivpn/default.nix
Date: Mon, 25 Oct 2021 12:56:36 +0000
Message-ID: <142854.patch.e26c5f581db5@nixpkgs.nixlore.dev>
In-Reply-To: <142854@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854/commits/e26c5f581db586294ec9fb19069da6700e007a38
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/openfortivpn/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index 804f0fdf6760..6c02e324d048 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -6,10 +6,6 @@
 , withPpp = stdenv.isLinux;
 }:
 
-  withSystemd = stdenv.isLinux;
-  withPpp     = stdenv.isLinux;
-
-in
 stdenv.mkDerivation rec {
   pname = "openfortivpn";
   version = "1.17.1";
