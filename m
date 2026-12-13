From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fex: add iedame to maintainers
Date: Sun, 13 Dec 2026 08:52:02 +0000
Message-ID: <601748.patch.e2dbbd254a92@nixpkgs.nixlore.dev>
In-Reply-To: <601748@nixpkgs.nixlore.dev>
References: <601748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601748/commits/e2dbbd254a923383945181f23cfe3ffbc728d4a3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fe/fex/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index f2bd559e145d..e3a0c570c427 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -273,7 +273,10 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/FEX-Emu/FEX/releases/tag/FEX-${finalAttrs.version}";
     platforms = [ "aarch64-linux" ];
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ andre4ik3 ];
+    maintainers = with lib.maintainers; [
+      andre4ik3
+      iedame
+    ];
     mainProgram = "FEXBash";
   };
 })
