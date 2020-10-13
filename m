From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/44] puddletag: mark broken
Date: Tue, 13 Oct 2020 17:00:15 +0000
Message-ID: <100428.patch.f66b4727d105@nixpkgs.nixlore.dev>
In-Reply-To: <100428@nixpkgs.nixlore.dev>
References: <100428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100428/commits/f66b4727d1057dc0441f1b672e8a72efc97f5a4a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0d5cf499321ef5348876d0e21d9397e2e819f3a)
---
 pkgs/applications/audio/puddletag/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
index 47ea078c4b2d..56fcdcc94cd2 100644
--- a/pkgs/applications/audio/puddletag/default.nix
+++ b/pkgs/applications/audio/puddletag/default.nix
@@ -30,5 +30,6 @@ python3Packages.buildPythonApplication rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ peterhoeg ];
     platforms = platforms.linux;
+    broken = true; # Needs Qt wrapping
   };
 }
