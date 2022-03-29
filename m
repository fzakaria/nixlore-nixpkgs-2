From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-remote: add meta.mainProgram
Date: Tue, 29 Mar 2022 02:03:26 +0000
Message-ID: <166173.patch.293b50a7fc1e@nixpkgs.nixlore.dev>
In-Reply-To: <166173@nixpkgs.nixlore.dev>
References: <166173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166173/commits/293b50a7fc1eed169966567c5bc7f1e67f7278eb
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/neovim-remote.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/neovim/neovim-remote.nix b/pkgs/applications/editors/neovim/neovim-remote.nix
index 2b1281ae21be..aca88252ebe1 100644
--- a/pkgs/applications/editors/neovim/neovim-remote.nix
+++ b/pkgs/applications/editors/neovim/neovim-remote.nix
@@ -41,5 +41,6 @@ with python3.pkgs; buildPythonApplication rec {
     license = licenses.mit;
     maintainers = with maintainers; [ edanaher ];
     platforms = platforms.unix;
+    mainProgram = "nvr";
   };
 }
