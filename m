From: "Alexis Quintero" <alexis_quintero@hotmail.com.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] vimPlugins: resolve github repository redirects
Date: Thu, 07 Jul 2022 05:22:38 +0000
Message-ID: <180424.patch.44d4627e1aad@nixpkgs.nixlore.dev>
In-Reply-To: <180424@nixpkgs.nixlore.dev>
References: <180424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180424/commits/44d4627e1aadd0ae842d659e613521aa110b04bb
X-GitHub-Login: IceCodeNew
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
