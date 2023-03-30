From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell_gpt: enable darwin
Date: Thu, 30 Mar 2023 16:08:22 +0000
Message-ID: <223927.patch.5101f722b7bf@nixpkgs.nixlore.dev>
In-Reply-To: <223927@nixpkgs.nixlore.dev>
References: <223927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223927/commits/5101f722b7bf12bdeb8b42489d5a2cf544d7ffea
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/shell_gpt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/shell_gpt/default.nix b/pkgs/tools/misc/shell_gpt/default.nix
index 695ceb15fe04..b8b3fbb1af51 100644
--- a/pkgs/tools/misc/shell_gpt/default.nix
+++ b/pkgs/tools/misc/shell_gpt/default.nix
@@ -33,7 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "sgpt";
     homepage = "https://github.com/TheR1D/shell_gpt";
     description = "Access ChatGPT from your terminal";
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.mit;
     maintainers = with maintainers; [ mglolenstine ];
   };
