From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] PR test 2
Date: Fri, 20 Jan 2023 21:44:52 +0000
Message-ID: <211832.patch.1b9cae47355f@nixpkgs.nixlore.dev>
In-Reply-To: <211832@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832/commits/1b9cae47355feb8ce68ef8be33f13ae120a2745a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/unit/he/heisenbridge/pkg-fun.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/unit/he/heisenbridge/pkg-fun.nix b/pkgs/unit/he/heisenbridge/pkg-fun.nix
index 2535cfc9a8fc..a8414a0b1b0d 100644
--- a/pkgs/unit/he/heisenbridge/pkg-fun.nix
+++ b/pkgs/unit/he/heisenbridge/pkg-fun.nix
@@ -39,6 +39,7 @@ in python.pkgs.buildPythonApplication rec {
 
   nativeCheckInputs = with python.pkgs; [
     pytestCheckHook
+    pytestCheckHook
   ];
 
   meta = with lib; {
