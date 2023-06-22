From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linthesia: add ckie as maintainer
Date: Thu, 22 Jun 2023 12:16:26 +0000
Message-ID: <239186.patch.9d6ad87ccd90@nixpkgs.nixlore.dev>
In-Reply-To: <239186@nixpkgs.nixlore.dev>
References: <239186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239186/commits/9d6ad87ccd9056f59bcd5df6046d24330f3f6426
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/239186#issuecomment-1615928290
---
 pkgs/games/linthesia/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/linthesia/default.nix b/pkgs/games/linthesia/default.nix
index c95d81387534..0fd252e7ba5d 100644
--- a/pkgs/games/linthesia/default.nix
+++ b/pkgs/games/linthesia/default.nix
@@ -50,5 +50,6 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ ckie ];
   };
 }
