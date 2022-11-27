From: "def" <dettlaff@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyTelegramBotAPI: fix build
Date: Sun, 27 Nov 2022 19:13:50 +0000
Message-ID: <203326.patch.cf1d332853e7@nixpkgs.nixlore.dev>
In-Reply-To: <203326@nixpkgs.nixlore.dev>
References: <203326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203326/commits/cf1d332853e7e48858d257f01949af660d08e030
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4a3681a21cc3195a92bceb7fe81ad9f5cc6fdc2)
---
 pkgs/development/python-modules/pyTelegramBotAPI/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
index 5fb31f9fdde2..03ed9fc5884d 100644
--- a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
+++ b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , aiohttp
 , requests
+, fastapi
 , pythonOlder
 }:
 
@@ -21,6 +22,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     requests
+    fastapi
   ];
 
   pythonImportsCheck = [
