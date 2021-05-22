From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/python-modules/powerline-mem-segment/default.nix
Date: Sat, 22 May 2021 06:01:12 +0000
Message-ID: <123978.patch.2c8241606b5c@nixpkgs.nixlore.dev>
In-Reply-To: <123978@nixpkgs.nixlore.dev>
References: <123978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123978/commits/2c8241606b5c0c9b2dc3839d1ab7d71bc8bf8506
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/powerline-mem-segment/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/powerline-mem-segment/default.nix b/pkgs/development/python-modules/powerline-mem-segment/default.nix
index bdda307b023f..5ce84236b040 100644
--- a/pkgs/development/python-modules/powerline-mem-segment/default.nix
+++ b/pkgs/development/python-modules/powerline-mem-segment/default.nix
@@ -1,7 +1,7 @@
-{ lib,
-  buildPythonPackage,
-  fetchPypi,
-  psutil
+{ lib
+, buildPythonPackage
+, fetchPypi
+, psutil
 }:
 
 buildPythonPackage rec {
