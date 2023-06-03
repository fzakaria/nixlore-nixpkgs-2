From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.fastavro: fix version
Date: Sat, 03 Jun 2023 06:58:00 +0000
Message-ID: <235714.patch.1bdd709caaab@nixpkgs.nixlore.dev>
In-Reply-To: <235714@nixpkgs.nixlore.dev>
References: <235714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235714/commits/1bdd709caaabe3e46e6694f54c18e5ecb202fa57
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version bump got accidentally reverted by a bad merge
between ee060756f734453de5879720f493fd96161aa12d &
eba43ed0171f58cf8541123bf1a91a9f93e9f52a
---
 pkgs/development/python-modules/fastavro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
index 2360c8a74b4c..6cc980db09c6 100644
--- a/pkgs/development/python-modules/fastavro/default.nix
+++ b/pkgs/development/python-modules/fastavro/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "fastavro";
-  version = "1.7.2";
+  version = "1.7.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
