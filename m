From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/61] gloo fix version
Date: Mon, 30 Jan 2023 10:02:13 +0000
Message-ID: <213532.patch.36a626ece1e2@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/36a626ece1e242e5dcfddf17a06e1c355522a121
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/gloo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/gloo/default.nix b/pkgs/development/libraries/science/math/gloo/default.nix
index b543ef5c6812..5c913c062918 100644
--- a/pkgs/development/libraries/science/math/gloo/default.nix
+++ b/pkgs/development/libraries/science/math/gloo/default.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gloo";
-  version = "unstable-2022-10-17";
+  version = "unstable-2023-01-17";
 
   src = fetchFromGitHub {
     owner = "facebookincubator";
