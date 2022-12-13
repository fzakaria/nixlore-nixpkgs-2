From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.deploykit: add changelog to meta
Date: Tue, 13 Dec 2022 15:55:17 +0000
Message-ID: <205929.patch.051dd317287b@nixpkgs.nixlore.dev>
In-Reply-To: <205929@nixpkgs.nixlore.dev>
References: <205929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205929/commits/051dd317287b49a0878955dcbd5507e65cd89b7f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deploykit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/deploykit/default.nix b/pkgs/development/python-modules/deploykit/default.nix
index aa81ea3ba3e5..671ac0213c51 100644
--- a/pkgs/development/python-modules/deploykit/default.nix
+++ b/pkgs/development/python-modules/deploykit/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Execute commands remote via ssh and locally in parallel with python";
     homepage = "https://github.com/numtide/deploykit";
+    changelog = "https://github.com/numtide/deploykit/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ mic92 zowoq ];
     platforms = platforms.unix;
