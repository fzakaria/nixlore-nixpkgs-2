From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Tue, 13 Apr 2021 15:24:53 +0000
Message-ID: <119342.patch.e71b9fa7ed5e@nixpkgs.nixlore.dev>
In-Reply-To: <119342@nixpkgs.nixlore.dev>
References: <119342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119342/commits/e71b9fa7ed5efe93520a503f36b42cfdb241e8e8
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 661ef2773f6a..e6a8f1f83996 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -413,8 +413,8 @@ let
             name = "github-vscode-theme";
             publisher = "github";
             version = "3.0.0";
-            sha256 =
-              "1a77mbx75xfsfdlhgzghj9i7ik080bppc3jm8c00xp6781987fpa";
+            sha256 = "1a77mbx75xfsfdlhgzghj9i7ik080bppc3jm8c00xp6781987fpa";
+
           };
           meta = with lib; {
             description = "GitHub theme for VS Code";
