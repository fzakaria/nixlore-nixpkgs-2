From: "humancalico" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whooops
Date: Sat, 10 Oct 2020 18:30:20 +0000
Message-ID: <100169.patch.3474c11c8015@nixpkgs.nixlore.dev>
In-Reply-To: <100169@nixpkgs.nixlore.dev>
References: <100169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100169/commits/3474c11c8015d902635334a34d9abbc1bb31d41a
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index a0238f883b96..5f4c933eb429 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -201,7 +201,7 @@ in rec {
     src = pkgs.fetchFromGitHub {
       owner = "arcticicestudio";
       repo = "nord-tmux";
-      rev = "8cf490184259bd423571415d4d73a20d8fb1850b";
+      rev = "v${version}";
       sha256 = "14xhh49izvjw4ycwq5gx4if7a0bcnvgsf3irywc3qps6jjcf5ymk";
     };
   };
