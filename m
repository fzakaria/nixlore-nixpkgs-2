From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smbmap: unstable-2023-03-29 -> 1.9.1
Date: Sun, 11 Jun 2023 11:51:04 +0000
Message-ID: <237184.patch.5f4fe47957a6@nixpkgs.nixlore.dev>
In-Reply-To: <237184@nixpkgs.nixlore.dev>
References: <237184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237184/commits/5f4fe47957a680fb0c170a76eb5e64cb8a264ddd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ShawnDEvans/smbmap/releases/tag/v1.9.1
---
 pkgs/tools/security/smbmap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/smbmap/default.nix b/pkgs/tools/security/smbmap/default.nix
index a32503083638..7da066712ba5 100644
--- a/pkgs/tools/security/smbmap/default.nix
+++ b/pkgs/tools/security/smbmap/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "smbmap";
-  version = "unstable-2023-03-29";
+  version = "1.9.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ShawnDEvans";
     repo = "smbmap";
-    rev = "ce60773320e11b2ecd1ce1b5ab2a62d43d4a4423";
-    hash = "sha256-4DdiICH3B7x8Wr5CcqiuhCHPv6W/5bT5MGdXkyE0OKA=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NsxmH1W5VUckGvqqTIrxhaVz0l7gsHmc8KJuvC/iVbA=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
