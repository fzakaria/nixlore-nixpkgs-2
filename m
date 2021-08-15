From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.google-cloud-trace: 1.2.0 -> 1.3.2
Date: Sun, 15 Aug 2021 10:57:29 +0000
Message-ID: <134163.patch.2f34c57d1450@nixpkgs.nixlore.dev>
In-Reply-To: <134163@nixpkgs.nixlore.dev>
References: <134163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134163/commits/2f34c57d1450816140cf263a70ce2c7fb0081d59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/google-cloud-trace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-trace/default.nix b/pkgs/development/python-modules/google-cloud-trace/default.nix
index 3e96e06c8a0c..429207e3f902 100644
--- a/pkgs/development/python-modules/google-cloud-trace/default.nix
+++ b/pkgs/development/python-modules/google-cloud-trace/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-trace";
-  version = "1.2.0";
+  version = "1.3.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "3683477a5d747451332a38d6c8cea652b5991db1f6e4c39907fa3679708ac218";
+    sha256 = "37663f0d95f2c4c4b0f92fece7c889beb2bfa7614cfc1e4ee3aecf72dafeb5d4";
   };
 
   propagatedBuildInputs = [ google-api-core google-cloud-core proto-plus ];
