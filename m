From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python311: 3.11.0b5 -> 3.11.0rc1
Date: Fri, 28 Oct 2022 09:56:33 +0000
Message-ID: <198246.patch.a8915694b1a7@nixpkgs.nixlore.dev>
In-Reply-To: <198246@nixpkgs.nixlore.dev>
References: <198246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198246/commits/a8915694b1a77a9dd65b50907d79a21fda03b586
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/3.11/whatsnew/changelog.html#python-3-11-0-beta-5
(cherry picked from commit 7363ab9ebb2d3f3ce617abd2420ed922647c85de)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index d7ce616226e3..abbdf9f2e437 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -199,9 +199,9 @@ in {
       major = "3";
       minor = "11";
       patch = "0";
-      suffix = "b5";
+      suffix = "rc1";
     };
-    sha256 = "sha256-OBC9IvfcNKmcKi60uFJkpN9PBe9ZxODMwuqC7pxJFpg=";
+    sha256 = "sha256-U6U3fDeoosbaB1sU651jN0V59/PHGPog8KH7sOlKkis=";
     inherit (darwin) configd;
     inherit passthruFun;
   };
