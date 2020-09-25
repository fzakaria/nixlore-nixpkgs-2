From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luigi: 3.0.1 -> 3.0.2
Date: Fri, 25 Sep 2020 21:22:27 +0000
Message-ID: <98804.patch.00aef98014e4@nixpkgs.nixlore.dev>
In-Reply-To: <98804@nixpkgs.nixlore.dev>
References: <98804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98804/commits/00aef98014e45d5c0e8eaba88dc8e0470b84be73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/luigi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/luigi/default.nix b/pkgs/applications/networking/cluster/luigi/default.nix
index 98b71cfe112e..e0a6cd48d6ea 100644
--- a/pkgs/applications/networking/cluster/luigi/default.nix
+++ b/pkgs/applications/networking/cluster/luigi/default.nix
@@ -9,11 +9,11 @@ let
   };
 in with python.pkgs; buildPythonApplication rec {
   pname = "luigi";
-  version = "3.0.1";
+  version = "3.0.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "02c480f5pjgqsvqnkaw7f6n4nhdspmhq5w7lw8sgg2v3jghg8n7i";
+    sha256 = "b4b1ccf086586d041d7e91e68515d495c550f30e4d179d63863fea9ccdbb78eb";
   };
 
   propagatedBuildInputs = [ dateutil tornado_5 python-daemon boto3 ];
