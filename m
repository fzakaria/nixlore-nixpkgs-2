From: "Davide Dapelo" <dav.dap83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tensorflow: new version
Date: Wed, 12 Jul 2023 12:25:05 +0000
Message-ID: <243066.patch.0c044ffc6b1b@nixpkgs.nixlore.dev>
In-Reply-To: <243066@nixpkgs.nixlore.dev>
References: <243066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243066/commits/0c044ffc6b1b15c649e00df0d827e63cc17fc102
X-GitHub-Login: davidedapelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index ba7c36c9503c..792be1d465e0 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -98,7 +98,7 @@ let
 
   tfFeature = x: if x then "1" else "0";
 
-  version = "2.11.1";
+  version = "2.13.0";
   variant = lib.optionalString cudaSupport "-gpu";
   pname = "tensorflow${variant}";
 
