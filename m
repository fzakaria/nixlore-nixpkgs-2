From: "Mohamed A. Elmeligy" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] xfce-polkit: init at 0.3
Date: Tue, 27 Jun 2023 12:17:13 +0000
Message-ID: <240110.patch.093b24893f91@nixpkgs.nixlore.dev>
In-Reply-To: <240110@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110/commits/093b24893f9167bda0164f80e2b1f1d2c899164d
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- solve syntax issue with the maintainers
---
 pkgs/desktops/xfce/core/xfce-polkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/xfce-polkit/default.nix b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
index 1c10869b7e4c..b0359579586e 100644
--- a/pkgs/desktops/xfce/core/xfce-polkit/default.nix
+++ b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ncopa/xfce-polkit";
     license = [ licenses.gpl2Plus ];
     platforms = platforms.unix;
-    maintainers = teams.xfce.members ++ with maintainers; [ baronleonardo ];
+    maintainers = teams.xfce.members ++ (with maintainers; [ baronleonardo ]);
   };
 }
