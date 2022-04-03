From: "Jia Xiaodong" <xdjiaxd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/applications/misc/sioyek/default.nix
Date: Sun, 03 Apr 2022 11:25:59 +0000
Message-ID: <167023.patch.5c0481109c0d@nixpkgs.nixlore.dev>
In-Reply-To: <167023@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023/commits/5c0481109c0d7fe2a19dfbdb6bd18f94b1c21a35
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typo!

Co-authored-by: ajs124 <ajs124@users.noreply.github.com>
---
 pkgs/applications/misc/sioyek/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
index fb39f2912333..a62478e21e45 100644
--- a/pkgs/applications/misc/sioyek/default.nix
+++ b/pkgs/applications/misc/sioyek/default.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/ahrm/sioyek/releases";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = [ mainterners.podocarp ];
+    maintainers = [ maintainers.podocarp ];
   };
 }
