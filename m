From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/78] g203-led: expand platforms to unix
Date: Wed, 30 Mar 2022 05:47:24 +0000
Message-ID: <166371.patch.d84b4d89ad1e@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/d84b4d89ad1e736d304bab265b3bcf4a635968df
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/g203-led/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/g203-led/default.nix b/pkgs/tools/misc/g203-led/default.nix
index 7290b57a3236..532d7001ba9a 100644
--- a/pkgs/tools/misc/g203-led/default.nix
+++ b/pkgs/tools/misc/g203-led/default.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ r-burns ];
     homepage = "https://github.com/smasty/g203-led";
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
