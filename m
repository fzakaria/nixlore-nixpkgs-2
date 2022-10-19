From: "rxiao" <ran.xiao@silverpond.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix formatting
Date: Wed, 19 Oct 2022 06:07:31 +0000
Message-ID: <196708.patch.28da6e7346cf@nixpkgs.nixlore.dev>
In-Reply-To: <196708@nixpkgs.nixlore.dev>
References: <196708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196708/commits/28da6e7346cfc422402041bd5245873ad9ead863
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mediapipe/binary-hashes.nix | 2 +-
 pkgs/development/python-modules/mediapipe/default.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mediapipe/binary-hashes.nix b/pkgs/development/python-modules/mediapipe/binary-hashes.nix
index 4cff7274b558..14e4637bc652 100644
--- a/pkgs/development/python-modules/mediapipe/binary-hashes.nix
+++ b/pkgs/development/python-modules/mediapipe/binary-hashes.nix
@@ -6,4 +6,4 @@
   cp310 = {
     sha256 = "4a9622deabc54ebf259f5f958789c7e92a38d01938ae0dd01de017c4eb799580";
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
index f85f966cf25a..a1ec3b6cb95f 100644
--- a/pkgs/development/python-modules/mediapipe/default.nix
+++ b/pkgs/development/python-modules/mediapipe/default.nix
@@ -48,7 +48,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pythonRelaxDepsHook autoPatchelfHook ];
 
   pythonRemoveDeps = [ "opencv-contrib-python" ];
-  
+    
   pythonRelaxDeps = ["protobuf"];
 
   propagatedBuildInputs = with python.pkgs;[
