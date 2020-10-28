From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtensorflow-bin: unmark as broken
Date: Wed, 28 Oct 2020 16:39:06 +0000
Message-ID: <101950.patch.a608d9386261@nixpkgs.nixlore.dev>
In-Reply-To: <101950@nixpkgs.nixlore.dev>
References: <101950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101950/commits/a608d9386261d2bee3cda464e019a0a7109b2f53
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/tensorflow/bin.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/tensorflow/bin.nix b/pkgs/development/libraries/science/math/tensorflow/bin.nix
index 9050a0df266a..0609e4bd27a9 100644
--- a/pkgs/development/libraries/science/math/tensorflow/bin.nix
+++ b/pkgs/development/libraries/science/math/tensorflow/bin.nix
@@ -73,6 +73,5 @@ in stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ basvandijk ];
-    broken = true;
   };
 }
