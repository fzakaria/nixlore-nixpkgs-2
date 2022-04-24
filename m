From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.pytorch-pfn-extras: move comment out of multi line string
Date: Sun, 24 Apr 2022 23:40:56 +0000
Message-ID: <170158.patch.40c43c9651b8@nixpkgs.nixlore.dev>
In-Reply-To: <170158@nixpkgs.nixlore.dev>
References: <170158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170158/commits/40c43c9651b80aa30d8439fb72fb07abf9d99368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Ainsworth <skainsworth@gmail.com>
---
 pkgs/development/python-modules/pytorch-pfn-extras/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index c36f52d08fad..a9a6dfeabd0d 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -25,8 +25,8 @@ buildPythonPackage rec {
 
   checkInputs = [ onnx pytestCheckHook torchvision ];
 
+  # ignore all pytest warnings
   preCheck = ''
-    # ignore all pytest warnings
     rm pytest.ini
   '';
 
