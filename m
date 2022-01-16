From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
Date: Sun, 16 Jan 2022 22:28:09 +0000
Message-ID: <155270.patch.473c29d8b30f@nixpkgs.nixlore.dev>
In-Reply-To: <155270@nixpkgs.nixlore.dev>
References: <155270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155270/commits/473c29d8b30fed1070dd0c445309a6a73eb798aa
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ripe-atlas-cousteau/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
index e10d7b2b7e50..6d3c9d5e397d 100644
--- a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
@@ -8,6 +8,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 }:
+
 buildPythonPackage rec {
   pname = "ripe-atlas-cousteau";
   version = "1.5.1";
