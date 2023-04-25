From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kbibtex: specify meta.platforms
Date: Tue, 25 Apr 2023 23:38:45 +0000
Message-ID: <228229.patch.bb34e9035bb8@nixpkgs.nixlore.dev>
In-Reply-To: <228229@nixpkgs.nixlore.dev>
References: <228229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228229/commits/bb34e9035bb87a0a4e3c274f1d3507224602763b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes Hydra build it on aarch64-linux too.
---
 pkgs/applications/office/kbibtex/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/kbibtex/default.nix b/pkgs/applications/office/kbibtex/default.nix
index 1b80627b222e..1b3b4accc4ea 100644
--- a/pkgs/applications/office/kbibtex/default.nix
+++ b/pkgs/applications/office/kbibtex/default.nix
@@ -74,5 +74,6 @@ mkDerivation rec {
     changelog = "https://invent.kde.org/office/kbibtex/-/raw/v${version}/ChangeLog";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ dotlambda ];
+    platforms = platforms.linux;
   };
 }
