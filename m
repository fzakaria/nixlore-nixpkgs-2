From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.posix_ipc: normalize pname
Date: Sun, 08 Jan 2023 06:08:08 +0000
Message-ID: <209631.patch.55883b4e1164@nixpkgs.nixlore.dev>
In-Reply-To: <209631@nixpkgs.nixlore.dev>
References: <209631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209631/commits/55883b4e116409a248c028cee25c559852d662a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posix_ipc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/posix_ipc/default.nix b/pkgs/development/python-modules/posix_ipc/default.nix
index 39b088f506f7..0df261793e40 100644
--- a/pkgs/development/python-modules/posix_ipc/default.nix
+++ b/pkgs/development/python-modules/posix_ipc/default.nix
@@ -5,7 +5,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "posix_ipc";
+  pname = "posix-ipc";
   version = "1.1.1";
   format = "setuptools";
 
