From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ghp-import: move fetchPypi argument
Date: Mon, 26 Apr 2021 21:57:05 +0000
Message-ID: <120794.patch.b35cbf454e2d@nixpkgs.nixlore.dev>
In-Reply-To: <120794@nixpkgs.nixlore.dev>
References: <120794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120794/commits/b35cbf454e2d5c82a801de1a36ff55d650c04d66
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghp-import/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ghp-import/default.nix b/pkgs/development/python-modules/ghp-import/default.nix
index d9ff92a7d66d..37a35febdf03 100644
--- a/pkgs/development/python-modules/ghp-import/default.nix
+++ b/pkgs/development/python-modules/ghp-import/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
-, dateutil
 , fetchPypi
+, dateutil
 }:
 
 buildPythonPackage rec {
