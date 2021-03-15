From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] Update pkgs/tools/misc/bepasty/default.nix
Date: Mon, 15 Mar 2021 15:12:27 +0000
Message-ID: <116429.patch.f3d3da608381@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/f3d3da6083811e1203e29c04b0b494c249a69f2a
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
---
 pkgs/tools/misc/bepasty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
index 343971e1534e..b87d92399f37 100644
--- a/pkgs/tools/misc/bepasty/default.nix
+++ b/pkgs/tools/misc/bepasty/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     sha256 = "sha256-rgb/xFYvZ44JUGw+RYfJVfg6stE/y/YjY6XSwO32Qkc=";
   };
 
-  checkInputs = [ pytest selenium ];
+  checkInputs = [ pytestCheckHook selenium ];
 
   # No tests in sdist
   doCheck = false;
