From: "Sky Leite" <sky@leite.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxPlay 1.65 -> 1.66
Date: Sat, 09 Sep 2023 16:05:30 +0000
Message-ID: <254261.patch.d1a0b1d4619f@nixpkgs.nixlore.dev>
In-Reply-To: <254261@nixpkgs.nixlore.dev>
References: <254261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254261/commits/d1a0b1d4619fdc6a4ccb3e631fc6b78bf8a933fd
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uxplay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/uxplay/default.nix b/pkgs/servers/uxplay/default.nix
index 707ed4999023..a1bf3a206dc1 100644
--- a/pkgs/servers/uxplay/default.nix
+++ b/pkgs/servers/uxplay/default.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uxplay";
-  version = "1.65.3";
+  version = "1.66";
 
   src = fetchFromGitHub {
     owner = "FDH2";
