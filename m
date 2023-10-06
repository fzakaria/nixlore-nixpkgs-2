From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2n-tls: 1.3.50 -> 1.3.54
Date: Fri, 06 Oct 2023 19:41:54 +0000
Message-ID: <259440.patch.60ee8647e1b2@nixpkgs.nixlore.dev>
In-Reply-To: <259440@nixpkgs.nixlore.dev>
References: <259440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259440/commits/60ee8647e1b258cae0f0060981a248eb75c8f35f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/aws/s2n-tls/releases/tag/v1.3.51
- https://github.com/aws/s2n-tls/releases/tag/v1.3.52
- https://github.com/aws/s2n-tls/releases/tag/v1.3.53
- https://github.com/aws/s2n-tls/releases/tag/v1.3.54
---
 pkgs/development/libraries/s2n-tls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index c1483f90c433..cf2997eef5d2 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.3.50";
+  version = "1.3.54";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-B+znuvQ7TTl2u4rw64ylPywfpr066Yf8Wg0qrdByGRE=";
+    hash = "sha256-e0kK4IbjpclH3rYkGskcno6CqJXDoq0NsTTC++VOErk=";
   };
 
   nativeBuildInputs = [ cmake ];
