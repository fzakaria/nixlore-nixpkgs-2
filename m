From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins: resolve github repository redirects
Date: Sat, 01 Jul 2023 06:44:35 +0000
Message-ID: <240857.patch.f069dc92af0a@nixpkgs.nixlore.dev>
In-Reply-To: <240857@nixpkgs.nixlore.dev>
References: <240857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240857/commits/f069dc92af0a13350fb3b57ab9cf746e5870c251
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 735c515f6257..72104fcbe8f6 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6531,8 +6531,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "willothy";
       repo = "nvim-cokeline";
-      rev = "02284b9987af8bc48f45d5090ca593c09773e74d";
-      sha256 = "1qmi593ffa9szcv2sff4kbldijndz466m3pas38pzasrazw03cmi";
+      rev = "bd34d316a3b4787802cb2a524d9b9d33008726b9";
+      sha256 = "08kvr5891x87vhpqr2r1mn3nn0k5pyxj7g52ldzdlzdfzhdx2wwl";
     };
     meta.homepage = "https://github.com/willothy/nvim-cokeline/";
   };
