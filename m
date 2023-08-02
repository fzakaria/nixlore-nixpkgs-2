From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mrkd: add meta.mainProgram
Date: Wed, 02 Aug 2023 06:25:02 +0000
Message-ID: <246720.patch.e5dce04f63d4@nixpkgs.nixlore.dev>
In-Reply-To: <246720@nixpkgs.nixlore.dev>
References: <246720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246720/commits/e5dce04f63d45f22366aa2b089265fa648fb3788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mrkd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/mrkd/default.nix b/pkgs/tools/text/mrkd/default.nix
index 1b97ef4b8c4d..b43b6cfdf6ab 100644
--- a/pkgs/tools/text/mrkd/default.nix
+++ b/pkgs/tools/text/mrkd/default.nix
@@ -46,6 +46,7 @@ in python.pkgs.buildPythonApplication rec {
     description = "Write man pages using Markdown, and convert them to Roff or HTML";
     homepage = "https://github.com/refi64/mrkd";
     license = licenses.bsd2;
+    mainProgram = "mrkd";
     maintainers = with maintainers; [ prusnak ];
   };
 }
