From: "Mohamed A. Elmeligy" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] xfce-polkit: init at 0.3
Date: Tue, 27 Jun 2023 12:17:10 +0000
Message-ID: <240110.patch.f48c595be35c@nixpkgs.nixlore.dev>
In-Reply-To: <240110@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110/commits/f48c595be35c8e8b32b78188ac0c0f0738481d59
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- A simple PolicyKit authentication agent for XFCE
- maintainers: add baronleonardo
---
 pkgs/desktops/xfce/core/xfce-polkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/xfce-polkit/default.nix b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
index 7bc7a8ac619c..071118b01e8c 100644
--- a/pkgs/desktops/xfce/core/xfce-polkit/default.nix
+++ b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ncopa/xfce-polkit";
     license = [ licenses.gpl2Plus ];
     platforms = platforms.unix;
-    maintainers = teams.xfce.members;
+    maintainers = teams.xfce.members ++ with maintainers; [ baronleonardo ];
   };
 }
