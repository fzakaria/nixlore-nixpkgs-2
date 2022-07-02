From: "Alexis Quintero" <alexis_quintero@hotmail.com.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vimPlugins: resolve github repository redirects
Date: Sat, 02 Jul 2022 17:23:47 +0000
Message-ID: <179929.patch.289b06396dd7@nixpkgs.nixlore.dev>
In-Reply-To: <179929@nixpkgs.nixlore.dev>
References: <179929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179929/commits/289b06396dd760003aef11b485bafc2a140fdf06
X-GitHub-Login: alexisquintero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 90374107fd67..f0200c68cb1f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5032,8 +5032,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "MunifTanjim";
       repo = "nui.nvim";
-      rev = "2d33512836cb603d58cb538e716a02c44547c6ab";
-      sha256 = "0axdjxdnp78lyln7z5l4nqxa5vmcl7wlpsxk7x64wxkdgk0qfdlq";
+      rev = "796dc8293be59acc0c0d53b99e7dca7c32db4413";
+      sha256 = "19hdg4d0azzsijn20mq14h74f7vb01v1mv3dbcqdv5pyby50r8a6";
     };
     meta.homepage = "https://github.com/MunifTanjim/nui.nvim/";
   };
