From: "Denbeigh Stevens" <denbeigh@denbeighstevens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn: 1.22.18 -> 1.22.19
Date: Sun, 12 Jun 2022 00:31:07 +0000
Message-ID: <177350.patch.ee4e2ac16962@nixpkgs.nixlore.dev>
In-Reply-To: <177350@nixpkgs.nixlore.dev>
References: <177350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177350/commits/ee4e2ac16962cbb7a3bbe58d8965660a69fc25fc
X-GitHub-Login: denbeigh2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index d934eadcdf8a..b3bc6bc62b95 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "yarn";
-  version = "1.22.18";
+  version = "1.22.19";
 
   src = fetchzip {
     url = "https://github.com/yarnpkg/yarn/releases/download/v${version}/yarn-v${version}.tar.gz";
-    sha256 = "sha256-gI4v/WPWrNa2i2oct8Ns7bpDzmDCy+c86pGKpNznhh0=";
+    sha256 = "sha256-12wUuWH+kkqxAgVYkyhIYVtexjv8DFP9kLpFLWg+h0o=";
   };
 
   buildInputs = [ nodejs ];
