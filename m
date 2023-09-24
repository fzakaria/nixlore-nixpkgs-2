From: =?utf-8?q?Corn=C3=A9_Dorrestijn?= <contact@corne.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] vimPlugins: resolve github repository redirects
Date: Sun, 24 Sep 2023 19:30:28 +0000
Message-ID: <257125.patch.19344d575556@nixpkgs.nixlore.dev>
In-Reply-To: <257125@nixpkgs.nixlore.dev>
References: <257125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257125/commits/19344d575556b95dba369e5dfb3944d87704d4a3
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 829501717cdf..4ff3641af40c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5999,12 +5999,12 @@ final: prev:
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "2023-09-23";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "dfacf16679b120c50c8a2dcefe00f77932523708";
-      sha256 = "1fkf3qjicn6y6n54ziwfh9hpxgvkg31wvjdl1nxhxfdx2rif3vnm";
+      rev = "7bd45be6f327cd4f7c5ef08000734916de8af94e";
+      sha256 = "1mav0580b6mjb67454sq9i7kcgvxigkc6w5nmip68n1ghksss1df";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
   };
