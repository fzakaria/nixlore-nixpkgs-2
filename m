From: "wunderbrick" <lambdafuzz@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove wunderbrick from juniper maintainers
Date: Sat, 18 Jun 2022 16:57:09 +0000
Message-ID: <178167.patch.004b209ebe2c@nixpkgs.nixlore.dev>
In-Reply-To: <178167@nixpkgs.nixlore.dev>
References: <178167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178167/commits/004b209ebe2ccbcf242bbcd52e71da1da620cdbf
X-GitHub-Login: wunderbrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/juniper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/juniper/default.nix b/pkgs/development/compilers/juniper/default.nix
index 3db60dc17bcf..ff6751104ac0 100644
--- a/pkgs/development/compilers/juniper/default.nix
+++ b/pkgs/development/compilers/juniper/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.juniper-lang.org/";
     license = licenses.mit;
-    maintainers = with maintainers; [ wunderbrick ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
