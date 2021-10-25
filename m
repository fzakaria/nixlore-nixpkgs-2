From: "Mert Akengin" <5755154+spacelatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update pkgs/tools/networking/openfortivpn/default.nix
Date: Mon, 25 Oct 2021 12:56:33 +0000
Message-ID: <142854.patch.dd2f625c778f@nixpkgs.nixlore.dev>
In-Reply-To: <142854@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854/commits/dd2f625c778ff7f1080c7e87772cd5793dbb4cc2
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/openfortivpn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index edfc7522f059..906d26d419be 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  withSystemd = stdenv.isLinux && !(systemd == null);
+  withSystemd = stdenv.isLinux;
   withPpp     = stdenv.isLinux;
 
 in
