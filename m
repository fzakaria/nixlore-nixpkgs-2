From: =?utf-8?q?Sebasti=C3=A1n_Zaffarano?= <sebastian.zaffarano@wolt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix linting error
Date: Fri, 24 Feb 2023 11:48:26 +0000
Message-ID: <218007.patch.d86af5d02c45@nixpkgs.nixlore.dev>
In-Reply-To: <218007@nixpkgs.nixlore.dev>
References: <218007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218007/commits/d86af5d02c45fe34d2107c27134ce00701e9dae0
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/insomnia/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
index 1ba9c04a81af..bbbebca2d890 100644
--- a/pkgs/development/web/insomnia/default.nix
+++ b/pkgs/development/web/insomnia/default.nix
@@ -32,7 +32,7 @@ let
       "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.deb";
     sha256 = "sha256-BJAiDv+Zg+wU6ovAkuMVTGN9WElOlC96m/GEYrg6exE=";
   } else if stdenv.isDarwin then fetchurl {
-    url = 
+    url =
       "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
     sha256 = "sha256-sAsSuCMFJL41GRGdXJgECPVKcCHkDM3lVHYiSqkM/K8=";
   } else throw "Not supported on ${stdenv.hostPlatform.system}.";
