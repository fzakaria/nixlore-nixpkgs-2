From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minitube: mark as broken
Date: Wed, 23 Nov 2022 14:47:48 +0000
Message-ID: <202535.patch.27c10010ebf2@nixpkgs.nixlore.dev>
In-Reply-To: <202535@nixpkgs.nixlore.dev>
References: <202535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202535/commits/27c10010ebf25055aba84519b3efdc898cb13701
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/minitube/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/minitube/default.nix b/pkgs/applications/video/minitube/default.nix
index eda58349bd86..6bcbe75846f4 100644
--- a/pkgs/applications/video/minitube/default.nix
+++ b/pkgs/applications/video/minitube/default.nix
@@ -33,5 +33,6 @@ mkDerivation rec {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ ];
+    broken = true; # 2022-11-23
   };
 }
