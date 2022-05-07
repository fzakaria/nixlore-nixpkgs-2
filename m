From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] fixup! diy: init at unstable-2022-01-04
Date: Sat, 07 May 2022 09:38:56 +0000
Message-ID: <171934.patch.dc4a11db0482@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/dc4a11db0482a806a5b7d5c57dd7ff91881c0fd5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/diy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/diy/default.nix b/pkgs/development/libraries/diy/default.nix
index d871301b7d5c..32daf3d45c48 100644
--- a/pkgs/development/libraries/diy/default.nix
+++ b/pkgs/development/libraries/diy/default.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.kitware.com/diatomic/diy";
     license = licenses.bsd3; # Actually BSD-3-Clause-LBNL
     platforms = platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = with maintainers; [ jtojnar ];
   };
 }
