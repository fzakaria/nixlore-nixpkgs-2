From: "Tomo" <68489118+Tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] poco: adopt package
Date: Wed, 17 May 2023 03:41:56 +0000
Message-ID: <232340.patch.f730c41470d8@nixpkgs.nixlore.dev>
In-Reply-To: <232340@nixpkgs.nixlore.dev>
References: <232340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232340/commits/f730c41470d8fd29a935a07f0a10f58d656a95c1
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poco/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/poco/default.nix b/pkgs/development/libraries/poco/default.nix
index 7d2ee79e2b82..1459d605acbe 100644
--- a/pkgs/development/libraries/poco/default.nix
+++ b/pkgs/development/libraries/poco/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     homepage = "https://pocoproject.org/";
     description = "Cross-platform C++ libraries with a network/internet focus";
     license = licenses.boost;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = with maintainers; [ orivej tomodachi94 ];
     platforms = platforms.unix;
   };
 }
