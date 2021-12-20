From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins: resolve github repository redirects
Date: Mon, 20 Dec 2021 17:47:37 +0000
Message-ID: <151437.patch.db1d388e76e7@nixpkgs.nixlore.dev>
In-Reply-To: <151437@nixpkgs.nixlore.dev>
References: <151437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151437/commits/db1d388e76e708e7360aefff794a42e54ec38f15
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/deprecated.json | 2 +-
 pkgs/misc/vim-plugins/generated.nix   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/deprecated.json b/pkgs/misc/vim-plugins/deprecated.json
index a0abc5190bac..556a81ead9c4 100644
--- a/pkgs/misc/vim-plugins/deprecated.json
+++ b/pkgs/misc/vim-plugins/deprecated.json
@@ -1,6 +1,6 @@
 {
     "compe-tmux": {
-        "date": "2021-12-18",
+        "date": "2021-12-20",
         "new": "cmp-tmux"
     },
     "gist-vim": {
diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 4d01cb938c47..099af04589e2 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -4048,8 +4048,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "MunifTanjim";
       repo = "nui.nvim";
-      rev = "cbd62dd53283e7c91a7224594105f99c4d47e396";
-      sha256 = "0gs0isn2026fsdmxd06gnd7ynnkd0m1rvs7vymcwczgjrnrd11vq";
+      rev = "e4ee72ba93dcb91f2f9ecc3035251a08bf83f67e";
+      sha256 = "1ii961gjpa0ygkxnh16kxwbpnc0wrn4k9m284hiaagrbql148n7a";
     };
     meta.homepage = "https://github.com/MunifTanjim/nui.nvim/";
   };
