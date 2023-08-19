From: "Yt" <happysalada@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Update pkgs/development/python-modules/paddlepaddle/default.nix
Date: Sat, 19 Aug 2023 06:13:34 +0000
Message-ID: <250115.patch.c548d2fdc31b@nixpkgs.nixlore.dev>
In-Reply-To: <250115@nixpkgs.nixlore.dev>
References: <250115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250115/commits/c548d2fdc31b00910be68475d26943d8df7fa6d6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/paddlepaddle/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index cc998a695215..9c80d625645e 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, config
 , lib
 , buildPythonPackage
 , fetchPypi
