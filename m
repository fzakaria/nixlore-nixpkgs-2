From: "victor" <25647735+ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/misc/vscode-extensions/default.nix
Date: Tue, 20 Jul 2021 17:51:44 +0000
Message-ID: <130832.patch.526c7ac2d23c@nixpkgs.nixlore.dev>
In-Reply-To: <130832@nixpkgs.nixlore.dev>
References: <130832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130832/commits/526c7ac2d23c633699d5cb8bfa38575ff357d1ce
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index cedd067a1773..423ab52cb480 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -919,7 +919,7 @@ let
         };
       };
 
-      ms-vscode.cpptools = callPackage ./cpptools {};
+      ms-vscode.cpptools = callPackage ./cpptools { };
 
       ms-vscode-remote.remote-ssh = callPackage ./remote-ssh {};
 
