From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/misc/vscode-extensions/default.nix
Date: Mon, 22 Feb 2021 09:49:16 +0000
Message-ID: <113984.patch.b06cc178e101@nixpkgs.nixlore.dev>
In-Reply-To: <113984@nixpkgs.nixlore.dev>
References: <113984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113984/commits/b06cc178e1014a534a09fe3f86c8d381de1a83aa
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 33fe7f729e25..b3128428a9db 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -225,7 +225,7 @@ let
           version = "2.1.64";
           sha256 = "sha256-qsL1vWiEAYeWkMDNSrr1yzg0QxroEQQeznoDL3Ujy/o=";
         };
-        meta = {
+        meta = with lib; {
           license = licenses.mit;
         };
       };
