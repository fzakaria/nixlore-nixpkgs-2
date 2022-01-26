From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commitizen: 2.20.3 -> 2.20.4
Date: Wed, 26 Jan 2022 07:26:00 +0000
Message-ID: <156820.patch.0293eab6735b@nixpkgs.nixlore.dev>
In-Reply-To: <156820@nixpkgs.nixlore.dev>
References: <156820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156820/commits/0293eab6735becf69d1961770d552ab81ee828d5
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/commitizen/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
index fddffe6d198d..0d9e987092a0 100644
--- a/pkgs/applications/version-management/commitizen/default.nix
+++ b/pkgs/applications/version-management/commitizen/default.nix
@@ -11,17 +11,18 @@
 , pyyaml
 , argcomplete
 , typing-extensions
+, packaging
 }:
 
 buildPythonApplication rec {
   pname = "commitizen";
-  version = "2.20.3";
+  version = "2.20.4";
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-rAm2GTRxZIHQmn/FM0IwwH/2h+oOvzGmeVr5xkvD/zA=";
+    sha256 = "sha256-2DhWiUAkAkyNxYB1CGzUB2nGZeCWvFqSztrxasUPSXw=";
   };
 
   format = "pyproject";
@@ -38,6 +39,7 @@ buildPythonApplication rec {
     pyyaml
     argcomplete
     typing-extensions
+    packaging
   ];
 
   meta = with lib; {
