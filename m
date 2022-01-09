From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/tensorflow-datasets/default.nix
Date: Sun, 09 Jan 2022 09:19:01 +0000
Message-ID: <154117.patch.5ee24d78aeaf@nixpkgs.nixlore.dev>
In-Reply-To: <154117@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117/commits/5ee24d78aeaf8b255c2e45e00961cf87b2b64196
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/python-modules/tensorflow-datasets/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
index f5d7b6e9fb3f..98e38bba56ad 100644
--- a/pkgs/development/python-modules/tensorflow-datasets/default.nix
+++ b/pkgs/development/python-modules/tensorflow-datasets/default.nix
@@ -48,6 +48,7 @@ buildPythonPackage rec {
   };
 
   patches = [
+    # addresses https://github.com/tensorflow/datasets/issues/3673
     ./corruptions.patch
   ];
 
