From: "Rakesh Gupta" <50867187+Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Added missing input portpicker
Date: Tue, 01 Jun 2021 11:21:42 +0000
Message-ID: <125202.patch.95ce5ad3d86c@nixpkgs.nixlore.dev>
In-Reply-To: <125202@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202/commits/95ce5ad3d86cc30aa3ac6af8512dda121d2c676d
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added missing input portpicker
---
 pkgs/development/python-modules/keras-tuner/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
index 93649c0279c0..3fd77a8817d5 100644
--- a/pkgs/development/python-modules/keras-tuner/default.nix
+++ b/pkgs/development/python-modules/keras-tuner/default.nix
@@ -12,6 +12,7 @@
 , terminaltables
 , tensorflow_2
 , tensorflow-tensorboard_2
+, portpicker
  }:
 
 buildPythonPackage rec {
