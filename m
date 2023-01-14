From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-c-common: 0.8.5 -> 0.8.7
Date: Sat, 14 Jan 2023 05:49:08 +0000
Message-ID: <210638.patch.cb1183ab6c2a@nixpkgs.nixlore.dev>
In-Reply-To: <210638@nixpkgs.nixlore.dev>
References: <210638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210638/commits/cb1183ab6c2a356c8306b73e47b8f81a721fda79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aws-c-common/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
index 235c328da85e..cfe1b4e4367a 100644
--- a/pkgs/development/libraries/aws-c-common/default.nix
+++ b/pkgs/development/libraries/aws-c-common/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-common";
-  version = "0.8.5";
+  version = "0.8.7";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-kAwcVB39rcS59I2qJhYc7Xr3mXMWtKfN45jo+8BNHwA=";
+    sha256 = "sha256-tW8PRB8e4ArvWut4K+Sj9/JvKVWbSK7Ph9sGvvqrAg0=";
   };
 
   nativeBuildInputs = [ cmake ];
