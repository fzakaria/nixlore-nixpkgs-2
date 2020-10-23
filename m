From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/servers/fiche/default.nix
Date: Fri, 23 Oct 2020 14:17:49 +0000
Message-ID: <101469.patch.73a07960ed4e@nixpkgs.nixlore.dev>
In-Reply-To: <101469@nixpkgs.nixlore.dev>
References: <101469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101469/commits/73a07960ed4ea478f5d49b1a15aa0188b6d112e0
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@gmail.com>
---
 pkgs/servers/fiche/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/fiche/default.nix b/pkgs/servers/fiche/default.nix
index 5f300b6c6ebc..19978212fc7a 100644
--- a/pkgs/servers/fiche/default.nix
+++ b/pkgs/servers/fiche/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    install -m 0755 fiche $out/bin
+    install -Dm755 fiche -t $out/bin
   '';
 
   doCheck = true;
