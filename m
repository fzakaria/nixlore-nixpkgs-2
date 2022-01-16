From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] PR: address suggestion (1)
Date: Sun, 16 Jan 2022 22:35:13 +0000
Message-ID: <155273.patch.8c6932597ed7@nixpkgs.nixlore.dev>
In-Reply-To: <155273@nixpkgs.nixlore.dev>
References: <155273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155273/commits/8c6932597ed758d7f4466076910dcb67b31a31fe
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/ripe-atlas-tools/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/ripe-atlas-tools/default.nix b/pkgs/tools/networking/ripe-atlas-tools/default.nix
index fd636f1dab1c..3483388f1086 100644
--- a/pkgs/tools/networking/ripe-atlas-tools/default.nix
+++ b/pkgs/tools/networking/ripe-atlas-tools/default.nix
@@ -16,7 +16,6 @@ python3.pkgs.buildPythonApplication rec {
 
   checkInputs = with python3.pkgs; [
     sphinx
-    flake8
     pytestCheckHook
   ];
 
