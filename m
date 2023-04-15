From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nawk: unstable-2021-02-15 -> 20220122
Date: Sat, 15 Apr 2023 06:35:45 +0000
Message-ID: <226232.patch.bc95b98495fe@nixpkgs.nixlore.dev>
In-Reply-To: <226232@nixpkgs.nixlore.dev>
References: <226232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226232/commits/bc95b98495fe5310ffa9e122af0b83aae0690eef
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/nawk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/nawk/default.nix b/pkgs/tools/text/nawk/default.nix
index 580d30a58330..e9ae489a02e3 100644
--- a/pkgs/tools/text/nawk/default.nix
+++ b/pkgs/tools/text/nawk/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "nawk";
-  version = "unstable-2021-02-15";
+  version = "20220122";
 
   src = fetchFromGitHub {
     owner = "onetrueawk";
     repo = "awk";
-    rev = "c0f4e97e4561ff42544e92512bbaf3d7d1f6a671";
-    sha256 = "kQCvItpSJnDJMDvlB8ruY+i0KdjmAphRDqCKw8f0m/8=";
+    rev = version;
+    hash = "sha256-W5WkGk4WY3g1qSFjJxFBa8KY1k13oK6WAMg5GH6kKU4=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
