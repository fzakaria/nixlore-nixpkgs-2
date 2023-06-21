From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nitrokey-app2: add frogamic as maintainer
Date: Wed, 21 Jun 2023 21:00:42 +0000
Message-ID: <239052.patch.1dad437933c2@nixpkgs.nixlore.dev>
In-Reply-To: <239052@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052/commits/1dad437933c21dacf649749d33e8cc0201b77dcb
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nitrokey-app2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
index 0c5602498637..85f03003caca 100644
--- a/pkgs/tools/security/nitrokey-app2/default.nix
+++ b/pkgs/tools/security/nitrokey-app2/default.nix
@@ -90,7 +90,7 @@ buildPythonApplication rec {
     description = "Graphical application to manage Nitrokey devices";
     homepage = "https://github.com/Nitrokey/nitrokey-app2";
     license = licenses.asl20;
-    maintainers = with maintainers; [ panicgh ];
+    maintainers = with maintainers; [ panicgh frogamic ];
     mainProgram = "nitrokeyapp";
   };
 }
