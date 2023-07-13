From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neovim-qt: set mainProgram
Date: Thu, 13 Jul 2023 19:07:45 +0000
Message-ID: <243322.patch.392a9fbafe24@nixpkgs.nixlore.dev>
In-Reply-To: <243322@nixpkgs.nixlore.dev>
References: <243322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243322/commits/392a9fbafe247d2359f071b6ffc92f8cdff2d946
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/neovim-qt.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
index b9d0ab4ec23e..e4ea1981da9b 100644
--- a/pkgs/applications/editors/neovim/neovim-qt.nix
+++ b/pkgs/applications/editors/neovim/neovim-qt.nix
@@ -39,5 +39,6 @@ mkDerivation rec {
     license     = licenses.isc;
     maintainers = with maintainers; [ peterhoeg ];
     inherit (neovim.meta) platforms;
+    mainProgram = "nvim-qt";
   };
 }
