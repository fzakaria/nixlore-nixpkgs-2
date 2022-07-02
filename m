From: "Alexis Quintero" <alexis_quintero@hotmail.com.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vimPlugins: resolve github repository redirects
Date: Sat, 02 Jul 2022 17:23:51 +0000
Message-ID: <179929.patch.f3106650ea58@nixpkgs.nixlore.dev>
In-Reply-To: <179929@nixpkgs.nixlore.dev>
References: <179929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179929/commits/f3106650ea58137b55fec61cf8076ca6b68a0be9
X-GitHub-Login: alexisquintero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 3ffee9005a9e..da54a4e57bfa 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5632,8 +5632,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "kyazdani42";
       repo = "nvim-tree.lua";
-      rev = "cbbc799e6c5784fba9b6a842000caaebf07fa122";
-      sha256 = "0n0s4iyh5qf8g4x54sxmv8iq5fmc3nih609pzw5aw98dw3dj9d3c";
+      rev = "21516f447baf42f6f11421a017cd69306d5d5ff3";
+      sha256 = "13zsr6vpsmbaxzwd6hi5ng2n2ny6qhvzkwsi0srkc84xpw7ndp4m";
     };
     meta.homepage = "https://github.com/kyazdani42/nvim-tree.lua/";
   };
