From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/servers/misc/airsonic-advanced/default.nix
Date: Thu, 18 Nov 2021 09:57:58 +0000
Message-ID: <146476.patch.80d6bf701d79@nixpkgs.nixlore.dev>
In-Reply-To: <146476@nixpkgs.nixlore.dev>
References: <146476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146476/commits/80d6bf701d796711bff2a8694921b3359c557045
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/misc/airsonic-advanced/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/misc/airsonic-advanced/default.nix b/pkgs/servers/misc/airsonic-advanced/default.nix
index 8a6764110ace..96b3761afa38 100644
--- a/pkgs/servers/misc/airsonic-advanced/default.nix
+++ b/pkgs/servers/misc/airsonic-advanced/default.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-soLnjltoATjqNHRpcVcqiTSQGJwSSzxwKEMk/cr42YU=";
   };
 
-  buildCommand = ''
+  installPhase = ''
     mkdir -p "$out/webapps"
     cp "$src" "$out/webapps/airsonic.war"
   '';
