From: "o8opi" <o8opi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vimPlugins.vim-horizon: init at 2022-05-04
Date: Mon, 30 May 2022 07:13:05 +0000
Message-ID: <175440.patch.f466bcb5c05d@nixpkgs.nixlore.dev>
In-Reply-To: <175440@nixpkgs.nixlore.dev>
References: <175440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175440/commits/f466bcb5c05d30e50b665ec320fbeaea2592c18d
X-GitHub-Login: o8opi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5cd8c614c786..73313bc8eeb8 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9127,6 +9127,18 @@ final: prev:
     meta.homepage = "https://github.com/Twinside/vim-hoogle/";
   };
 
+  vim-horizon = buildVimPluginFrom2Nix {
+    pname = "vim-horizon";
+    version = "2022-05-04";
+    src = fetchFromGitHub {
+      owner = "ntk148v";
+      repo = "vim-horizon";
+      rev = "c98f2485622b24b565ae33f2f04b1966989cb8af";
+      sha256 = "0s4dl8kp03p73rm74hzd5fd2whcybm1mf6xqfaazgqmbc5bf26vp";
+    };
+    meta.homepage = "https://github.com/ntk148v/vim-horizon/";
+  };
+
   vim-html-template-literals = buildVimPluginFrom2Nix {
     pname = "vim-html-template-literals";
     version = "2021-06-03";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 1ce563d9d09f..5f4b9f939951 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -766,6 +766,7 @@ https://github.com/machakann/vim-highlightedyank/,,
 https://github.com/alx741/vim-hindent/,,
 https://github.com/GEverding/vim-hocon/,,
 https://github.com/Twinside/vim-hoogle/,,
+https://github.com/ntk148v/vim-horizon/,HEAD,
 https://github.com/jonsmithers/vim-html-template-literals/,,
 https://github.com/vim-utils/vim-husk/,,
 https://github.com/w0ng/vim-hybrid/,,
