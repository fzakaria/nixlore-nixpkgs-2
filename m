From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] openimageio: pin fmt_7 -> fmt_8
Date: Tue, 03 Jan 2023 03:02:48 +0000
Message-ID: <208834.patch.44c6d3cc10b6@nixpkgs.nixlore.dev>
In-Reply-To: <208834@nixpkgs.nixlore.dev>
References: <208834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208834/commits/44c6d3cc10b6a7caae885f8ee5dc9465fcc4880f
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to latest supported fmt.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09516b4aa160..43a4c611ea77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31639,7 +31639,7 @@ with pkgs;
   };
 
   openimageio = darwin.apple_sdk_11_0.callPackage ../development/libraries/openimageio {
-    fmt = fmt_7;
+    fmt = fmt_8;
   };
 
   openjump = callPackage ../applications/misc/openjump { };
