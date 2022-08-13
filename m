From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spot: add platforms.linux to meta.platforms
Date: Sat, 13 Aug 2022 22:41:03 +0000
Message-ID: <186531.patch.8bc6440d3b64@nixpkgs.nixlore.dev>
In-Reply-To: <186531@nixpkgs.nixlore.dev>
References: <186531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186531/commits/8bc6440d3b647c58d6037ba3143132c04a0f4d98
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Ensure Hydra builds this on aarch64-linux.
---
 pkgs/applications/audio/spot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/spot/default.nix b/pkgs/applications/audio/spot/default.nix
index 7dab868b941a..e995f8cfa1b9 100644
--- a/pkgs/applications/audio/spot/default.nix
+++ b/pkgs/applications/audio/spot/default.nix
@@ -80,5 +80,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/xou816/spot";
     license = licenses.mit;
     maintainers = with maintainers; [ jtojnar tomfitzhenry ];
+    platforms = platforms.linux;
   };
 }
