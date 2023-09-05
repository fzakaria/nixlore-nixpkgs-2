From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] drawterm: add meta.mainProgram
Date: Tue, 05 Sep 2023 20:14:57 +0000
Message-ID: <253508.patch.c2daa614001f@nixpkgs.nixlore.dev>
In-Reply-To: <253508@nixpkgs.nixlore.dev>
References: <253508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253508/commits/c2daa614001faf43f61b2c190f5d268f3eb18230
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/drawterm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
index 1a96f3bcfbe40..b5b6a1fb32f3f 100644
--- a/pkgs/tools/admin/drawterm/default.nix
+++ b/pkgs/tools/admin/drawterm/default.nix
@@ -64,5 +64,6 @@ stdenv.mkDerivation {
     license = licenses.mit;
     maintainers = with maintainers; [ luc65r moody ];
     platforms = platforms.linux;
+    mainProgram = "drawterm";
   };
 }
