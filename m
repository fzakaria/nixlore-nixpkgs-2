From: "Mert Akengin" <5755154+spacelatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Update pkgs/tools/networking/openfortivpn/default.nix
Date: Mon, 25 Oct 2021 12:56:35 +0000
Message-ID: <142854.patch.d13e0374cd9b@nixpkgs.nixlore.dev>
In-Reply-To: <142854@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854/commits/d13e0374cd9bcdf9e1afcc71c5c06bfefac17553
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/openfortivpn/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index 906d26d419be..804f0fdf6760 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -2,9 +2,10 @@
 , openssl
 , ppp
 , systemd
+, withSystemd = stdenv.isLinux;
+, withPpp = stdenv.isLinux;
 }:
 
-let
   withSystemd = stdenv.isLinux;
   withPpp     = stdenv.isLinux;
 
