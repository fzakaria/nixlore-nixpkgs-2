From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.theano: mark as broken
Date: Wed, 10 May 2023 10:30:18 +0000
Message-ID: <231048.patch.4e670ff3ffae@nixpkgs.nixlore.dev>
In-Reply-To: <231048@nixpkgs.nixlore.dev>
References: <231048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231048/commits/4e670ff3ffaebbcd521197e60b6e04c31021b2d4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

theano is old enough and will no longer be updated
---
 pkgs/development/python-modules/theano/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/theano/default.nix b/pkgs/development/python-modules/theano/default.nix
index 627941e6bc4a..1bcbda650a25 100644
--- a/pkgs/development/python-modules/theano/default.nix
+++ b/pkgs/development/python-modules/theano/default.nix
@@ -100,5 +100,6 @@ in buildPythonPackage rec {
     description = "A Python library for large-scale array computation";
     license = licenses.bsd3;
     maintainers = [ ];
+    broken = true;
   };
 }
