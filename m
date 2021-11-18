From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Fix sha256
Date: Thu, 18 Nov 2021 09:57:56 +0000
Message-ID: <146476.patch.325c41aa6bfe@nixpkgs.nixlore.dev>
In-Reply-To: <146476@nixpkgs.nixlore.dev>
References: <146476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146476/commits/325c41aa6bfe6e035138b3a867bc26ff63effa1f
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/airsonic-advanced/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/misc/airsonic-advanced/default.nix b/pkgs/servers/misc/airsonic-advanced/default.nix
index 94a1bdb917a7..a43112a76d1d 100644
--- a/pkgs/servers/misc/airsonic-advanced/default.nix
+++ b/pkgs/servers/misc/airsonic-advanced/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/airsonic-advanced/airsonic-advanced/releases/download/${version}/airsonic.war";
-    sha256 = "0la7px07gw1s4hfbw4x22nd31x2ddqbpr3kfkg6f4i2grh3218mh";
+    sha256 = "sha256-soLnjltoATjqNHRpcVcqiTSQGJwSSzxwKEMk/cr42YU=";
   };
 
   buildCommand = ''
