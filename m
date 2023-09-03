From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] shaq: add mig4ng to maintainers
Date: Sun, 03 Sep 2023 14:02:51 +0000
Message-ID: <253135.patch.78f308049e61@nixpkgs.nixlore.dev>
In-Reply-To: <253135@nixpkgs.nixlore.dev>
References: <253135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253135/commits/78f308049e61c533f20977f49969fd6d59a8d909
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/shaq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/shaq/default.nix b/pkgs/tools/audio/shaq/default.nix
index 5c281e670ee4f..a7072ece0ff5e 100644
--- a/pkgs/tools/audio/shaq/default.nix
+++ b/pkgs/tools/audio/shaq/default.nix
@@ -58,7 +58,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/woodruffw/shaq";
     changelog = "https://github.com/woodruffw/shaq/releases/tag/${src.rev}";
     license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
+    maintainers = with maintainers; [ figsoda mig4ng ];
     mainProgram = "shaq";
   };
 }
