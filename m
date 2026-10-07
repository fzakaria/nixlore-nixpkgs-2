From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hamrs-pro: 2.52.0 -> 2.54.0
Date: Wed, 07 Oct 2026 02:40:07 +0000
Message-ID: <571155.patch.0e287d204c94@nixpkgs.nixlore.dev>
In-Reply-To: <571155@nixpkgs.nixlore.dev>
References: <571155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571155/commits/0e287d204c942b02ce781497e5b5302d619220d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hamrs-pro/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/hamrs-pro/package.nix b/pkgs/by-name/ha/hamrs-pro/package.nix
index 17686c3a6d33..cdaf4369bbd2 100644
--- a/pkgs/by-name/ha/hamrs-pro/package.nix
+++ b/pkgs/by-name/ha/hamrs-pro/package.nix
@@ -8,23 +8,23 @@
 
 let
   pname = "hamrs-pro";
-  version = "2.52.0";
+  version = "2.54.0";
 
   throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-${version}-linux-x86_64.AppImage";
-      hash = "sha256-Zh/6F2vHGz8Aih4ld34ylKT5y5IuPbgnoAj8V6Z5lsk=";
+      hash = "sha256-2NCO9ueVt0+slVP44p3ZkPt7Uppm4FeCc47fu8df3JU=";
     };
 
     aarch64-linux = fetchurl {
       url = "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-${version}-linux-arm64.AppImage";
-      hash = "sha256-beOod63aKwfd1NrS7Or1p4KH5+KMdJ4AGo0mqIGDq9g=";
+      hash = "sha256-gD/MILXW8gRXfHIOtb9LjlvFiDV7VY/NCRhDkpQTQIw=";
     };
     aarch64-darwin = fetchurl {
       url = "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-${version}-mac-arm64.dmg";
-      hash = "sha256-M8JohJkY1U5NQHCiMg82pPhSH/bf1Hah+9jye9P8EzE=";
+      hash = "sha256-cculeonfLvf1P5310FCUD2+uM1w/d8WzenZIYirLxcg=";
     };
   };
 
