From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openhmd: unbreak
Date: Fri, 05 May 2023 22:10:54 +0000
Message-ID: <230216.patch.0fdd4fe0b6c3@nixpkgs.nixlore.dev>
In-Reply-To: <230216@nixpkgs.nixlore.dev>
References: <230216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230216/commits/0fdd4fe0b6c38a0e1d1e13b764b96b8580476b1a
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openhmd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/openhmd/default.nix b/pkgs/development/libraries/openhmd/default.nix
index cb6a54b7dff1..ce0630bee62f 100644
--- a/pkgs/development/libraries/openhmd/default.nix
+++ b/pkgs/development/libraries/openhmd/default.nix
@@ -60,6 +60,5 @@ stdenv.mkDerivation rec {
     license = licenses.boost;
     maintainers = with maintainers; [ oxij ];
     platforms = platforms.unix;
-    broken = true;
   };
 }
