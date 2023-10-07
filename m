From: "Arthur Outhenin-Chalandre" <arthur@cri.epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins: resolve github repository redirects
Date: Sat, 07 Oct 2023 22:01:58 +0000
Message-ID: <259640.patch.8a3ec33f7290@nixpkgs.nixlore.dev>
In-Reply-To: <259640@nixpkgs.nixlore.dev>
References: <259640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259640/commits/8a3ec33f7290b5bb65e0bccd05f119409f3de993
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e0ca15180e99..cc973b9e1667 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4080,12 +4080,12 @@ final: prev:
 
   haskell-tools-nvim = buildNeovimPlugin {
     pname = "haskell-tools.nvim";
-    version = "2023-10-20";
+    version = "2023-10-21";
     src = fetchFromGitHub {
       owner = "MrcJkb";
       repo = "haskell-tools.nvim";
-      rev = "407fe7098f1815613f8e82325c41e2a8728e35de";
-      sha256 = "1zdbkrqa5h5hhy3vkk5g1gb2mlsg17ikii5xjd5j7vsv2slxs6mw";
+      rev = "5cb31c5553862e15ce8a4a73ed2698ad42323020";
+      sha256 = "13hhlqg5fn9iwhrrfq2k77n5hzk2r9d32izhpx5015rbxn8cc3fv";
     };
     meta.homepage = "https://github.com/MrcJkb/haskell-tools.nvim/";
   };
