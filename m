From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/pypiserver/default.nix
Date: Tue, 10 May 2022 23:43:58 +0000
Message-ID: <172417.patch.7c05d1c9db40@nixpkgs.nixlore.dev>
In-Reply-To: <172417@nixpkgs.nixlore.dev>
References: <172417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172417/commits/7c05d1c9db4019fd11f8ea2425610aeb9543caff
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: austinbutler <austinbutler@users.noreply.github.com>
---
 pkgs/development/python-modules/pypiserver/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index 6357bc6f4565..ae7a98cfbe8a 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , fetchFromGitHub
 , lib
-, httpx
 , passlib
 , pytestCheckHook
 , setuptools
