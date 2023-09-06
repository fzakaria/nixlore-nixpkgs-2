From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins: resolve github repository redirects
Date: Wed, 06 Sep 2023 21:17:59 +0000
Message-ID: <253714.patch.525faa083dfc@nixpkgs.nixlore.dev>
In-Reply-To: <253714@nixpkgs.nixlore.dev>
References: <253714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253714/commits/525faa083dfcc27fa717c36a2b2a119487cd36a5
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2e708e6cc5c9..f529df13170a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -177,8 +177,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "LazyVim";
       repo = "LazyVim";
-      rev = "9d17c4308713e8db7ec03871ba62ff80a3bfb79c";
-      sha256 = "07czl4hm0ziqm9v6g6a8krs6766gz0zf1k1mfxl8yrs3c12j7ml5";
+      rev = "dd95de5dbe31ecb106305920cbd0e24e26c17afe";
+      sha256 = "1vmh1b8mwpwvfyigxhc5pnda1ddyccqgjz3jmn2pm101bwgg6424";
     };
     meta.homepage = "https://github.com/LazyVim/LazyVim/";
   };
