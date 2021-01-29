From: "Matthieu Coudron" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/misc/vim-plugins/overrides.nix
Date: Fri, 29 Jan 2021 11:26:41 +0000
Message-ID: <111150.patch.8836e634fb57@nixpkgs.nixlore.dev>
In-Reply-To: <111150@nixpkgs.nixlore.dev>
References: <111150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111150/commits/8836e634fb5776322a3d85ee25c9022db8df452e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/vim-plugins/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 9fad283a6163..ed3dfa233478 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -14,7 +14,8 @@
 , buildVimPluginFrom2Nix
 , nodePackages
 , dasht
-, sqlite, code-minimap
+, sqlite
+, code-minimap
 
 # deoplete-khard dependency
 , khard
