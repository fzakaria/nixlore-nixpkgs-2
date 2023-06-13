From: "gruve-p" <jackielove4u@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestion
Date: Tue, 13 Jun 2023 09:52:51 +0000
Message-ID: <237533.patch.9d78fc35aaac@nixpkgs.nixlore.dev>
In-Reply-To: <237533@nixpkgs.nixlore.dev>
References: <237533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237533/commits/9d78fc35aaac6961ef8412f0220654dbd11c61d7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee693fa326d386a6b130e6f41c612b33ee76331c)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c43fe7c71e3..5b9bcda0f0f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33715,7 +33715,7 @@ with pkgs;
   };
 
   groestlcoin  = libsForQt5.callPackage ../applications/blockchains/groestlcoin {
-    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
+    stdenv = darwin.apple_sdk_11_0.stdenv;
     boost = boost17x;
     withGui = true;
     inherit (darwin) autoSignDarwinBinariesHook;
