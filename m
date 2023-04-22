From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boatswain: add Darwin as broken
Date: Sat, 22 Apr 2023 23:56:17 +0000
Message-ID: <227709.patch.cf5de3e5bb0a@nixpkgs.nixlore.dev>
In-Reply-To: <227709@nixpkgs.nixlore.dev>
References: <227709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227709/commits/cf5de3e5bb0a44fb4a1285b6d98b8af8ad57b6e5
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/applications/misc/boatswain/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/boatswain/default.nix b/pkgs/applications/misc/boatswain/default.nix
index 5f77d19b7a23..955c479faf90 100644
--- a/pkgs/applications/misc/boatswain/default.nix
+++ b/pkgs/applications/misc/boatswain/default.nix
@@ -60,5 +60,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ _0xMRTT ];
+    broken = stdenv.isDarwin;
   };
 }
