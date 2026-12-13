From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/83] python3Packages.urlobject: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:45 +0000
Message-ID: <601939.patch.fef01fa969c6@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/fef01fa969c62b9a29316ff9d0ac4c862b126cb6
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ifc63f587cba72f5dcd4ae70fa65154316a6a6964
---
 pkgs/development/python-modules/urlobject/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/urlobject/default.nix b/pkgs/development/python-modules/urlobject/default.nix
index 692bfb030be3..2fb7d74a8e71 100644
--- a/pkgs/development/python-modules/urlobject/default.nix
+++ b/pkgs/development/python-modules/urlobject/default.nix
@@ -23,9 +23,6 @@ buildPythonPackage rec {
     setuptoolsBuildHook
   ];
 
-  # Tests use `nose`
-  doInstallCheck = false;
-
   pythonImportsCheck = [ "urlobject" ];
 
   meta = {
