From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update default.nix
Date: Fri, 23 Oct 2020 14:17:50 +0000
Message-ID: <101469.patch.90c318246727@nixpkgs.nixlore.dev>
In-Reply-To: <101469@nixpkgs.nixlore.dev>
References: <101469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101469/commits/90c318246727ec5d1dae6706ebe1d8f1ffc3d6f6
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/fiche/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/fiche/default.nix b/pkgs/servers/fiche/default.nix
index 19978212fc7a..10ce1c30a0cf 100644
--- a/pkgs/servers/fiche/default.nix
+++ b/pkgs/servers/fiche/default.nix
@@ -12,7 +12,6 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    mkdir -p $out/bin
     install -Dm755 fiche -t $out/bin
   '';
 
