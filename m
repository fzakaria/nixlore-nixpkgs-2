From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/misc/vscode-extensions/default.nix
Date: Tue, 13 Apr 2021 15:24:54 +0000
Message-ID: <119342.patch.1fb7dbf7384a@nixpkgs.nixlore.dev>
In-Reply-To: <119342@nixpkgs.nixlore.dev>
References: <119342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119342/commits/1fb7dbf7384ae2884901506d3a133bc683c02441
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index e6a8f1f83996..0b68563a282b 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -414,7 +414,6 @@ let
             publisher = "github";
             version = "3.0.0";
             sha256 = "1a77mbx75xfsfdlhgzghj9i7ik080bppc3jm8c00xp6781987fpa";
-
           };
           meta = with lib; {
             description = "GitHub theme for VS Code";
