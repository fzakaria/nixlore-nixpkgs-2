From: "Rakesh Gupta" <50867187+Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/development/python-modules/keras-tuner/default.nix
Date: Tue, 01 Jun 2021 11:21:40 +0000
Message-ID: <125202.patch.940958b78bdb@nixpkgs.nixlore.dev>
In-Reply-To: <125202@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202/commits/940958b78bdb4774aef1c894ec9aaf939d01d494
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/keras-tuner/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
index fbaa889b9f94..93649c0279c0 100644
--- a/pkgs/development/python-modules/keras-tuner/default.nix
+++ b/pkgs/development/python-modules/keras-tuner/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage rec {
     tensorflow-tensorboard_2
   ];
   checkInputs = [
+    portpicker
     pytestCheckHook
   ];
   meta = with lib; {
