From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.google-cloud-logging: 2.0.2 -> 2.1.1
Date: Fri, 15 Jan 2021 19:07:23 +0000
Message-ID: <109470.patch.3f0c5b82e7f7@nixpkgs.nixlore.dev>
In-Reply-To: <109470@nixpkgs.nixlore.dev>
References: <109470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109470/commits/3f0c5b82e7f7e32f1a1b8cab3c44c3d3ac6181fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-logging/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-logging/default.nix b/pkgs/development/python-modules/google-cloud-logging/default.nix
index 58d03f206fc7..77e3a6e81c63 100644
--- a/pkgs/development/python-modules/google-cloud-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-logging/default.nix
@@ -15,11 +15,11 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-logging";
-  version = "2.0.2";
+  version = "2.1.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0s09vs4rnq4637j8zw7grv3f4j7njqprm744b1knzldj91rg0vmi";
+    sha256 = "0736a25bb705ddd91f8becf442d50066b1be86e1936b50475988eb462b08561c";
   };
 
   propagatedBuildInputs = [ google-api-core google-cloud-core proto-plus ];
