From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.apache-beam: 2.37.0 -> 2.38.0
Date: Thu, 21 Apr 2022 13:24:43 +0000
Message-ID: <169583.patch.8295640fed83@nixpkgs.nixlore.dev>
In-Reply-To: <169583@nixpkgs.nixlore.dev>
References: <169583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169583/commits/8295640fed831244e441dbf78463ade1404ff3ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-beam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 8d774410ca35..08a84b53af90 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "apache-beam";
-  version = "2.37.0";
+  version = "2.38.0";
   disabled = pythonAtLeast "3.10";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "beam";
-    rev = "v${version}";
-    sha256 = "sha256-FmfTxRLqXUHhhAZIxCRx2+phX0bmU5rIHaftBU4yBJY=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-J9NcQq/TVYqt8G8QkDgXmU12v8XaFG9bnChWCmrh7vY=";
   };
 
   # See https://github.com/NixOS/nixpkgs/issues/156957.
