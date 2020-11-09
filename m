From: "Jamal Fanaian" <jamal@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update based on recommendations
Date: Mon, 09 Nov 2020 23:37:57 +0000
Message-ID: <103244.patch.a0c616acc9c3@nixpkgs.nixlore.dev>
In-Reply-To: <103244@nixpkgs.nixlore.dev>
References: <103244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103244/commits/a0c616acc9c3ef0b85d71529d1fd34c0e058697c
X-GitHub-Login: jamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gp-saml-gui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
index d15cd370358f..d4e04d549a19 100644
--- a/pkgs/tools/networking/gp-saml-gui/default.nix
+++ b/pkgs/tools/networking/gp-saml-gui/default.nix
@@ -3,7 +3,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gp-saml-gui";
-  version = "2020-10-13";
+  version = "unstable-2020-10-13";
 
   src = fetchFromGitHub {
     owner = "dlenski";
