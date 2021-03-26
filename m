From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dt-schema: 2021.2.1 -> 2021.3
Date: Fri, 26 Mar 2021 10:51:39 +0000
Message-ID: <117678.patch.6d691f7baf91@nixpkgs.nixlore.dev>
In-Reply-To: <117678@nixpkgs.nixlore.dev>
References: <117678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117678/commits/6d691f7baf91d649c7c70299d7699f8b83d31826
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dt-schema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/dt-schema/default.nix b/pkgs/development/tools/dt-schema/default.nix
index 7f439d9b59e8..8e15247e54b1 100644
--- a/pkgs/development/tools/dt-schema/default.nix
+++ b/pkgs/development/tools/dt-schema/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "dtschema";
-  version = "2021.2.1";
+  version = "2021.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "d9f88f069068dc5dc7e895785d7172d260cbbc34cab3b52704b20e89b80c6de8";
+    sha256 = "99972a8ef3f8840aa6b92535edbd680e08a79fa3e9533e35831d6ba60eb4a381";
   };
 
   nativeBuildInputs = [ setuptools_scm git ];
