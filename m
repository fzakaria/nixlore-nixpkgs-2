From: "Rakesh Gupta" <50867187+Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/development/python-modules/keras-tuner/default.nix
Date: Tue, 01 Jun 2021 11:21:38 +0000
Message-ID: <125202.patch.3583aa11f060@nixpkgs.nixlore.dev>
In-Reply-To: <125202@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202/commits/3583aa11f060d1067cf9d0ec7e55ad6066f5410f
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/keras-tuner/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
index 993fd51b0879..698fabcac135 100644
--- a/pkgs/development/python-modules/keras-tuner/default.nix
+++ b/pkgs/development/python-modules/keras-tuner/default.nix
@@ -37,7 +37,6 @@ buildPythonPackage rec {
     tensorflow-tensorboard_2
   ];
   checkInputs = [
-    pytest
     pytestCheckHook
   ];
   meta = with lib; {
