From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] zanshin: not broken
Date: Thu, 24 Dec 2020 11:28:54 +0000
Message-ID: <107527.patch.2e2047ef863e@nixpkgs.nixlore.dev>
In-Reply-To: <107527@nixpkgs.nixlore.dev>
References: <107527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107527/commits/2e2047ef863ea15922c316b65b5f7ee76deae5d7
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zanshin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/zanshin/default.nix b/pkgs/applications/office/zanshin/default.nix
index c724c239a459..843e7ec0145e 100644
--- a/pkgs/applications/office/zanshin/default.nix
+++ b/pkgs/applications/office/zanshin/default.nix
@@ -58,6 +58,5 @@ mkDerivation rec {
     maintainers = with maintainers; [ zraexy ];
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
-    broken = true;
   };
 }
