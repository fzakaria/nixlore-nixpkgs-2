From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tensorflow-tensorboard: 2.2.0 -> 2.3.0
Date: Wed, 23 Sep 2020 04:29:49 +0000
Message-ID: <98522.patch.2a1323fb8cfa@nixpkgs.nixlore.dev>
In-Reply-To: <98522@nixpkgs.nixlore.dev>
References: <98522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98522/commits/2a1323fb8cfad8a49791feb066fa48eec9d22dca
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow-tensorboard/2/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
index 5376b81c86ba..42f9f425cefb 100644
--- a/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
+++ b/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "tensorflow-tensorboard";
-  version = "2.2.0";
+  version = "2.3.0";
   format = "wheel";
 
   disabled = ! isPy3k; # Python 2 not supported any more in version 2.2
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     inherit version;
     format = "wheel";
     python = "py3";
-    sha256 = "1vdsgmr9i0nshcg884bfhr4rz5vnf90y8jdxdjx1319dmmsvqsxv";
+    sha256 = "0pmfirgdy52g0abh3mmb1nx6n5lwzhf070gg95dxs0gzhgnhjink";
   };
 
   propagatedBuildInputs = [
