From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.pymedio: 0.2.13 -> 0.2.14
Date: Fri, 09 Jun 2023 03:50:15 +0000
Message-ID: <236779.patch.abda6e319537@nixpkgs.nixlore.dev>
In-Reply-To: <236779@nixpkgs.nixlore.dev>
References: <236779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236779/commits/abda6e3195378e9dfdab7863b98f46f1c89c5c91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymedio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymedio/default.nix b/pkgs/development/python-modules/pymedio/default.nix
index bf220a4dc248..34d6d589d72c 100644
--- a/pkgs/development/python-modules/pymedio/default.nix
+++ b/pkgs/development/python-modules/pymedio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pymedio";
-  version = "0.2.13";
+  version = "0.2.14";
   disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "jcreinhold";
     repo = "pymedio";
     rev = "refs/tags/v${version}";
-    hash = "sha256-iHbClOrtYkHT1Nar+5j/ig4Krya8LdQdFB4Mmm5B9bg=";
+    hash = "sha256-x3CHoWASDrUoCXfj73NF+0Y/3Mb31dK2Lh+o4OD9ryk=";
   };
 
   # relax Python dep to work with 3.10.x and 3.11.x
