From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python39Packages.python-language-server: mark broken"
Date: Fri, 19 Nov 2021 17:09:33 +0000
Message-ID: <146644.patch.aaaa60b5a35d@nixpkgs.nixlore.dev>
In-Reply-To: <146644@nixpkgs.nixlore.dev>
References: <146644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146644/commits/aaaa60b5a35d19edc68c283ad6c534ca0326c55e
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
