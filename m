From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nodejs-12_x: 12.22.1 -> 12.22.2
Date: Fri, 02 Jul 2021 23:47:24 +0000
Message-ID: <129053.patch.77f9266ab706@nixpkgs.nixlore.dev>
In-Reply-To: <129053@nixpkgs.nixlore.dev>
References: <129053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129053/commits/77f9266ab706b30a712b53cd55be12ab69ebdd7f
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nodejs/node/releases/tag/v12.22.2
(cherry picked from commit a7a66aa2ea8715d5ce043f24d408a21fedf83c5f)
---
 pkgs/development/web/nodejs/v12.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v12.nix b/pkgs/development/web/nodejs/v12.nix
index 7fad6a020a88..776f84309da5 100644
--- a/pkgs/development/web/nodejs/v12.nix
+++ b/pkgs/development/web/nodejs/v12.nix
@@ -8,7 +8,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "12.22.1";
-    sha256 = "12drpkffn79xx84pffg9y2cn9fiwycgaa2rjj3ix6visfzvhsrfx";
+    version = "12.22.2";
+    sha256 = "1p281hdw3y32pnbfr7cdc9igv2yrzqg16pn4yj3g01pi3mbhbn3z";
     patches = lib.optional stdenv.isDarwin ./bypass-xcodebuild.diff;
   }
