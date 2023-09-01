From: "Kai Borowiak" <kai.borowiak@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] build: add missing variable
Date: Fri, 01 Sep 2023 09:00:37 +0000
Message-ID: <252734.patch.bff44a63dc11@nixpkgs.nixlore.dev>
In-Reply-To: <252734@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734/commits/bff44a63dc11818c2d25e5bde39d2f9f32ea596f
X-GitHub-Login: quartoxuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/restinstance/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
index ebefe44aac325..e0e14d22d23cc 100644
--- a/pkgs/development/python-modules/restinstance/default.nix
+++ b/pkgs/development/python-modules/restinstance/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , jsonschema
 , nox
+, pythonOlder
 }:
 
 buildPythonPackage rec {
