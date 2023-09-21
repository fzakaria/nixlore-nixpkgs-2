From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] ruby: use top-level libunwind
Date: Thu, 21 Sep 2023 22:35:13 +0000
Message-ID: <256590.patch.3ff9dca13deb@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/3ff9dca13debec94304709322f9f6bdac0486ce3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e0bfa4016f2..c06e0ccee9ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17591,7 +17591,7 @@ with pkgs;
   };
 
   inherit (callPackage ../development/interpreters/ruby {
-    inherit (darwin) libobjc libunwind;
+    inherit (darwin) libobjc;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   })
     mkRubyVersion
