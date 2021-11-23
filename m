From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] Revert "python39Packages.python-language-server: mark broken"
Date: Tue, 23 Nov 2021 05:37:49 +0000
Message-ID: <147092.patch.fad0d94ce86a@nixpkgs.nixlore.dev>
In-Reply-To: <147092@nixpkgs.nixlore.dev>
References: <147092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147092/commits/fad0d94ce86ad01d96f2c5768d18ab8bf3013a75
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8af91e5588a9ecbe9e39d4a1d6c50ee9d1847d6a.
---
 .../python-modules/python-language-server/default.nix           | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
index d85a2b7136ce..e0de396b7c76 100644
--- a/pkgs/development/python-modules/python-language-server/default.nix
+++ b/pkgs/development/python-modules/python-language-server/default.nix
@@ -85,8 +85,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/palantir/python-language-server";
     description = "An implementation of the Language Server Protocol for Python";
     license = licenses.mit;
-    # not compatible with jedi 0.18.0
-    broken = true;
     maintainers = [ ];
     # no longer maintained
     # see https://github.com/palantir/python-language-server/pull/918#issuecomment-817361554
