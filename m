From: "Tim Steinbach" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/python-modules/sagemaker/default.nix
Date: Tue, 16 Feb 2021 20:56:58 +0000
Message-ID: <113338.patch.29294210ab89@nixpkgs.nixlore.dev>
In-Reply-To: <113338@nixpkgs.nixlore.dev>
References: <113338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113338/commits/29294210ab8923bc5cb3dbbd3bf1d219a2b03edc
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/sagemaker/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
index 048e7e1808c6..15264df96ecd 100644
--- a/pkgs/development/python-modules/sagemaker/default.nix
+++ b/pkgs/development/python-modules/sagemaker/default.nix
@@ -26,8 +26,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description =
-      "Library for training and deploying machine learning models on Amazon SageMaker";
+    description = "Library for training and deploying machine learning models on Amazon SageMaker";
     homepage = "https://github.com/aws/sagemaker-python-sdk/";
     license = licenses.asl20;
     maintainers = with maintainers; [ nequissimus ];
