From: "Eduard Bopp" <contact@ebopp.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_kcat:_1.6.0_=E2=86=92_1.7.0?=
Date: Tue, 09 Nov 2021 13:54:12 +0000
Message-ID: <145195.patch.f2072a75b4cf@nixpkgs.nixlore.dev>
In-Reply-To: <145195@nixpkgs.nixlore.dev>
References: <145195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145195/commits/f2072a75b4cf808715403917fb2445dee1d1f191
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/kcat/default.nix b/pkgs/development/tools/kcat/default.nix
index 3e7c6fc1654c..7071ff651ebe 100644
--- a/pkgs/development/tools/kcat/default.nix
+++ b/pkgs/development/tools/kcat/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   pname = "kcat";
 
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "edenhill";
     repo = "kcat";
     rev = version;
-    sha256 = "0z3bw00s269myfd1xqksjyznmgp74xfs09xqlq347adsgby3cmfs";
+    sha256 = "sha256-koDhj/RQc9fhfqjrJylhURw6tppPELhLlBGbNVJsii8=";
   };
 
   nativeBuildInputs = [ pkg-config ];
