From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.google-cloud-redis: 2.1.1 -> 2.2.2
Date: Sun, 15 Aug 2021 10:06:44 +0000
Message-ID: <134157.patch.6fa17f01b221@nixpkgs.nixlore.dev>
In-Reply-To: <134157@nixpkgs.nixlore.dev>
References: <134157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134157/commits/6fa17f01b221ae8719fcd6a7dba19f4a1fde753f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/google-cloud-redis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-redis/default.nix b/pkgs/development/python-modules/google-cloud-redis/default.nix
index fe4ea4249c02..e1c0ae3cbe61 100644
--- a/pkgs/development/python-modules/google-cloud-redis/default.nix
+++ b/pkgs/development/python-modules/google-cloud-redis/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-redis";
-  version = "2.1.1";
+  version = "2.2.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "d97fde9361026ab67f53557a8fe9f3db26121959ab586fe453f42a401d40fb4c";
+    sha256 = "9718f19012bfeeea7eb76745da1673dd05de5cbc28f4bd19efc987e9a0b821c7";
   };
 
   propagatedBuildInputs = [ google-api-core libcst proto-plus ];
