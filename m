From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 04 Mar 2021 08:44:43 +0000
Message-ID: <115055.patch.1ce4c7ad9d75@nixpkgs.nixlore.dev>
In-Reply-To: <115055@nixpkgs.nixlore.dev>
References: <115055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115055/commits/1ce4c7ad9d75a1ed62e2aa1fdbd890a354f120a5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/p2p/deluge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 63b6b0671da9..2bd3cd739e66 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -62,7 +62,7 @@ pythonPackages.buildPythonPackage rec {
   checkInputs = with pythonPackages; [
     pytestCheckHook
     pytest-twisted
-    pytestcov
+    pytest-cov
     mock
     mccabe
     pylint
