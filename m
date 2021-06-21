From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/tools/inputmethods/evscript/default.nix
Date: Mon, 21 Jun 2021 02:53:32 +0000
Message-ID: <127621.patch.cd85be784030@nixpkgs.nixlore.dev>
In-Reply-To: <127621@nixpkgs.nixlore.dev>
References: <127621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127621/commits/cd85be78403028cfac040c0633335e794410bd74
X-GitHub-Login: MilesBreslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/evscript/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/evscript/default.nix b/pkgs/tools/inputmethods/evscript/default.nix
index 5d7f25f20b74..f774ce01d784 100644
--- a/pkgs/tools/inputmethods/evscript/default.nix
+++ b/pkgs/tools/inputmethods/evscript/default.nix
@@ -2,7 +2,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "evscript";
-  version = "git-2021-06-16";
+  version = "unstable-2021-06-16";
 
   src = fetchFromGitHub {
     owner = "myfreeweb";
