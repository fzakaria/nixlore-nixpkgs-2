From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.pkgs.gobject-stubs: Use lgpl21Plus license
Date: Thu, 17 Aug 2023 02:34:45 +0000
Message-ID: <249663.patch.3c500a0cc829@nixpkgs.nixlore.dev>
In-Reply-To: <249663@nixpkgs.nixlore.dev>
References: <249663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249663/commits/3c500a0cc8290c547151daf95a701509f2860f36
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/pygobject-stubs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
index 2cecb2e3867c..ab34b576e96f 100644
--- a/pkgs/development/python-modules/pygobject-stubs/default.nix
+++ b/pkgs/development/python-modules/pygobject-stubs/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     description = "PEP 561 Typing Stubs for PyGObject";
     homepage = "https://github.com/pygobject/pygobject-stubs";
     changelog = "https://github.com/pygobject/pygobject-stubs/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.lgpl21Only;
+    license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ hacker1024 ];
   };
 }
