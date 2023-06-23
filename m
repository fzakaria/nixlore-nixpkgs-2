From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: use nss matching firefox so that firefox works inside FHSEnv
Date: Fri, 23 Jun 2023 05:16:27 +0000
Message-ID: <239292.patch.87c45fb1e1e6@nixpkgs.nixlore.dev>
In-Reply-To: <239292@nixpkgs.nixlore.dev>
References: <239292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239292/commits/87c45fb1e1e61d1fd3b6967841d82e55231caed6
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index dee43cb4b2e0..85b24718483d 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -110,7 +110,7 @@ in buildFHSEnv rec {
     gnome2.GConf
     curlWithGnuTls
     nspr
-    nss
+    nss_latest
     cups
     libcap
     SDL2
