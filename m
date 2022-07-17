From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] privacyidea: 3.7.1 -> 3.7.2
Date: Sun, 17 Jul 2022 19:25:10 +0000
Message-ID: <181877.patch.0a0426ec7736@nixpkgs.nixlore.dev>
In-Reply-To: <181877@nixpkgs.nixlore.dev>
References: <181877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181877/commits/0a0426ec773698840bf9ff11d3debbcaceec2579
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/privacyidea/privacyidea/releases/tag/v3.7.2
(cherry picked from commit 1360dd9d71eed35465e46318e3b4a26af466827d)
---
 pkgs/applications/misc/privacyidea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/privacyidea/default.nix b/pkgs/applications/misc/privacyidea/default.nix
index d89364280795..84312cf4c917 100644
--- a/pkgs/applications/misc/privacyidea/default.nix
+++ b/pkgs/applications/misc/privacyidea/default.nix
@@ -82,13 +82,13 @@ let
 in
 python3'.pkgs.buildPythonPackage rec {
   pname = "privacyIDEA";
-  version = "3.7.1";
+  version = "3.7.2";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-c5pWbBaOFQd7z3BvtYgrnZBiknLBDCE6So76Q68AptA=";
+    sha256 = "sha256-bjMw69nKecv87nwsLfb4+h677WjZlkVcIpVe53AI9WU=";
     fetchSubmodules = true;
   };
 
