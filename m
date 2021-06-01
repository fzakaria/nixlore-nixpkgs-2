From: "Rakesh Gupta" <50867187+Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/development/python-modules/keras-tuner/default.nix
Date: Tue, 01 Jun 2021 11:21:39 +0000
Message-ID: <125202.patch.8ecb0ced567a@nixpkgs.nixlore.dev>
In-Reply-To: <125202@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202/commits/8ecb0ced567aee5bbe3346aed2e13a2d8ab21077
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/keras-tuner/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
index 698fabcac135..fbaa889b9f94 100644
--- a/pkgs/development/python-modules/keras-tuner/default.nix
+++ b/pkgs/development/python-modules/keras-tuner/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pytest
 , pytestCheckHook
 , colorama
 , scikitlearn
