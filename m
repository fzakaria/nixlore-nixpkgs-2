From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python38.pkgs.rope: enable build
Date: Tue, 16 Jun 2020 15:22:07 +0000
Message-ID: <90616.patch.8a9556a36aab@nixpkgs.nixlore.dev>
In-Reply-To: <90616@nixpkgs.nixlore.dev>
References: <90616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90616/commits/8a9556a36aabb3cd64dd53e4b059ce9969249e5a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rope/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
index c7b75bab7424..fd7bf55ad52c 100644
--- a/pkgs/development/python-modules/rope/default.nix
+++ b/pkgs/development/python-modules/rope/default.nix
@@ -4,8 +4,6 @@ buildPythonPackage rec {
   pname = "rope";
   version = "0.17.0";
 
-  disabled = pythonAtLeast "3.8";  # 0.17 should support Python 3.8
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "658ad6705f43dcf3d6df379da9486529cf30e02d9ea14c5682aa80eb33b649e1";
