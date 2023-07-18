From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cc2538-bsl: remove unused rec
Date: Tue, 18 Jul 2023 18:20:13 +0000
Message-ID: <244201.patch.99c6837a65d2@nixpkgs.nixlore.dev>
In-Reply-To: <244201@nixpkgs.nixlore.dev>
References: <244201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244201/commits/99c6837a65d2fd240092dbddb019d1731da983dc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cc2538-bsl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cc2538-bsl/default.nix b/pkgs/tools/misc/cc2538-bsl/default.nix
index 77280835fe06..2fb7fc2030a8 100644
--- a/pkgs/tools/misc/cc2538-bsl/default.nix
+++ b/pkgs/tools/misc/cc2538-bsl/default.nix
@@ -4,7 +4,7 @@ python3Packages.buildPythonPackage rec {
   pname = "cc2538-bsl";
   version = "unstable-2022-08-03";
 
-  src = fetchFromGitHub rec {
+  src = fetchFromGitHub {
     owner = "JelmerT";
     repo = pname;
     rev = "538ea0deb99530e28fdf1b454e9c9d79d85a3970";
