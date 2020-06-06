From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/misc/tmux-plugins/default.nix
Date: Sat, 06 Jun 2020 10:41:52 +0000
Message-ID: <89623.patch.51649fc89597@nixpkgs.nixlore.dev>
In-Reply-To: <89623@nixpkgs.nixlore.dev>
References: <89623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89623/commits/51649fc89597cb66470260544953b963941c8d89
X-GitHub-Login: nixypanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index df2542b055c1..452c52be4876 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -202,7 +202,7 @@ in rec {
       sha256 = "10s0xdhmg0dhpj13ybcq72pw3xgb2dq5v5h2mwidzqyh9g17wndh";
     };
   };
-  
+
   onedark-theme = mkDerivation {
     pluginName = "onedark-theme";
     version = "unstable-2020-06-07";
