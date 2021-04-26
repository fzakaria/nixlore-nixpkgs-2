From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ghp-import: reorder arguments
Date: Mon, 26 Apr 2021 21:57:02 +0000
Message-ID: <120794.patch.65191d7e7d96@nixpkgs.nixlore.dev>
In-Reply-To: <120794@nixpkgs.nixlore.dev>
References: <120794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120794/commits/65191d7e7d964c7021216c8c14a21ac560593846
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghp-import/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghp-import/default.nix b/pkgs/development/python-modules/ghp-import/default.nix
index b226a2827952..1126da579e94 100644
--- a/pkgs/development/python-modules/ghp-import/default.nix
+++ b/pkgs/development/python-modules/ghp-import/default.nix
@@ -1,7 +1,7 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , dateutil
 , fetchPypi
-, lib
 }:
 
 buildPythonPackage rec {
