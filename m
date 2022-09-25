From: "Stanislav Asunkin" <1353637+stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: 6.5.2 -> 6.7.0
Date: Sun, 25 Sep 2022 17:41:20 +0000
Message-ID: <192919.patch.0ea523cb3f0f@nixpkgs.nixlore.dev>
In-Reply-To: <192919@nixpkgs.nixlore.dev>
References: <192919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192919/commits/0ea523cb3f0f44da9a25de66e65146454a3073ee
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-lint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index d8a3e2e674dc..62af40ec39d0 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -22,13 +22,13 @@
 
 buildPythonPackage rec {
   pname = "ansible-lint";
-  version = "6.5.2";
+  version = "6.7.0";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-9EMsdMDyiyhwoYi0mZWS9jOAQvMNDG9O4RsyRAyp/+Q=";
+    sha256 = "sha256-oREpUVLS3oEoV8rGuyxrADMVgm2crhQQpPEOPuslWwk=";
   };
 
   postPatch = ''
