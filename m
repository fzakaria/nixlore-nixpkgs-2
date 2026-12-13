From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/83] python3Packages.sanic-testing: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:33 +0000
Message-ID: <601939.patch.50efd267af8c@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/50efd267af8cccd89ef2fe56bc551348bd7ab37f
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I69281dbc4757f843381179d888f5b1c26a6a6964
---
 pkgs/development/python-modules/sanic-testing/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/sanic-testing/default.nix b/pkgs/development/python-modules/sanic-testing/default.nix
index 618dc89e5337..29e5548e76a7 100644
--- a/pkgs/development/python-modules/sanic-testing/default.nix
+++ b/pkgs/development/python-modules/sanic-testing/default.nix
@@ -42,8 +42,6 @@ buildPythonPackage rec {
   # Check in passthru.tests.pytest to escape infinite recursion with sanic
   doCheck = false;
 
-  doInstallCheck = false;
-
   passthru.tests = {
     pytest = callPackage ./tests.nix { };
   };
