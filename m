From: "James Wood" <jammyatjammy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reformat inherits
Date: Wed, 30 Jun 2021 22:33:08 +0000
Message-ID: <128827.patch.82d817e24fe6@nixpkgs.nixlore.dev>
In-Reply-To: <128827@nixpkgs.nixlore.dev>
References: <128827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128827/commits/82d817e24fe6a0097683cb551ec32c022bae9714
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/neovim/utils.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 8a3fd74910b5..f506b4a18097 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -170,10 +170,7 @@ let
         inherit withPython3;
         extraPython3Packages = compatFun extraPython3Packages;
         inherit extraLuaPackages;
-        inherit withNodeJs withRuby viAlias vimAlias;
-        inherit configure;
-        inherit extraName;
-        inherit wrapRc;
+        inherit withNodeJs withRuby viAlias vimAlias configure extraName wrapRc;
       };
     in
     assert withPython -> throw "Python2 support has been removed from neovim, please remove withPython and extraPythonPackages.";
