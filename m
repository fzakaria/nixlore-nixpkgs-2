From: "Mika Naylor" <mail@autophagy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.black: 21.9b0 -> 21.10b0
Date: Tue, 02 Nov 2021 08:58:32 +0000
Message-ID: <144213.patch.43ec3bcf8e7f@nixpkgs.nixlore.dev>
In-Reply-To: <144213@nixpkgs.nixlore.dev>
References: <144213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144213/commits/43ec3bcf8e7fafc2f0fc63d4fc87df6cf8760911
X-GitHub-Login: autophagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/black/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index eef639fad1c6..98616cb6a1d5 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -20,13 +20,13 @@
 
 buildPythonPackage rec {
   pname = "black";
-  version = "21.9b0";
+  version = "21.10b0";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-feTPx+trcQ3jJXEtQBJWiRAdIdJSg+7X6ZmHIs8Q65E=";
+    sha256 = "sha256:0cqg0f32hjvyjj0hg17b65qkzcirys0nvrfsygjmycif14lj55d9";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
