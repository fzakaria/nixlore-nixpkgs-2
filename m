From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdown: 3.14.0 -> 4.0.1
Date: Mon, 04 Oct 2021 06:39:31 +0000
Message-ID: <140445.patch.8ae5532b74c6@nixpkgs.nixlore.dev>
In-Reply-To: <140445@nixpkgs.nixlore.dev>
References: <140445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140445/commits/8ae5532b74c6390d4e4ca8e68890edd40bfc46d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index 41220683a575..76bd4db64319 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonApplication rec {
   pname = "gdown";
-  version = "3.14.0";
+  version = "4.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-pxmdfmt3YQnyUWEYadDde6IC5Nm5faNugvn8omLMXSE=";
+    sha256 = "sha256-gCXzaF+qG+0prci3eN4wWTWyzaLWkbNftHlX4RQMnzI=";
   };
 
   propagatedBuildInputs = [ filelock requests tqdm setuptools six ];
