From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.qiskit-ibmq-provider: 0.18.1 -> 0.18.3
Date: Wed, 12 Jan 2022 22:04:39 +0000
Message-ID: <154811.patch.b7858a63137a@nixpkgs.nixlore.dev>
In-Reply-To: <154811@nixpkgs.nixlore.dev>
References: <154811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154811/commits/b7858a63137ab7d7dd3b8c8ad38dd5ed95b140cb
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit-ibmq-provider/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
index 5b304bf38984..3d86813e7689 100644
--- a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
+++ b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
@@ -40,7 +40,7 @@ let
 in
 buildPythonPackage rec {
   pname = "qiskit-ibmq-provider";
-  version = "0.18.1";
+  version = "0.18.3";
 
   disabled = pythonOlder "3.6";
 
@@ -48,7 +48,7 @@ buildPythonPackage rec {
     owner = "Qiskit";
     repo = pname;
     rev = version;
-    sha256 = "sha256-rySSCyI+62G7kL1ZRtjX1WeWj3LPXECvrlXAcIDINF4=";
+    sha256 = "sha256-J0T78NDhrv7CeBbVy7srs1PcEN9tGgshJIl3gS0NPNg=";
   };
 
   propagatedBuildInputs = [
@@ -86,6 +86,8 @@ buildPythonPackage rec {
     # slow tests
     "test_websocket_retry_failure"
     "test_invalid_url"
+    "test_result_decoder"
+    "test_invalid_response"
   ];
 
   # Skip tests that rely on internet access (mostly to IBM Quantum Experience cloud).
