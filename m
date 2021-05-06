From: "Artturi" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Thu, 06 May 2021 08:04:30 +0000
Message-ID: <121892.patch.06aec08bb0b6@nixpkgs.nixlore.dev>
In-Reply-To: <121892@nixpkgs.nixlore.dev>
References: <121892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121892/commits/06aec08bb0b65f55bcad76601ba850e5835da63a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/argyllcms/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
index d3b46a387031..69c555560392 100644
--- a/pkgs/tools/graphics/argyllcms/default.nix
+++ b/pkgs/tools/graphics/argyllcms/default.nix
@@ -13,9 +13,6 @@ stdenv.mkDerivation rec {
     # while on me. It might be good to find a mirror
     url = "https://www.argyllcms.com/Argyll_V${version}_src.zip";
     sha256 = "sha256-EcVwYJfJbWWXl58O3ulsrWgUYTgR4uWdMgb0Z140Pu4=";
-
-    # The argyllcms web server doesn't like curl ...
-    curlOpts = "--user-agent 'Mozilla/5.0'";
   };
 
   patches = [ ./gcc5.patch ];
