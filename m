From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/78] footswitch: expand platforms to unix
Date: Wed, 30 Mar 2022 05:47:23 +0000
Message-ID: <166371.patch.f0a42d1db561@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/f0a42d1db561f8bd6aa50633d63f3d2a784ff33e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/footswitch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/footswitch/default.nix b/pkgs/tools/inputmethods/footswitch/default.nix
index 9cfdbd393bd9..cebec7b05f5e 100644
--- a/pkgs/tools/inputmethods/footswitch/default.nix
+++ b/pkgs/tools/inputmethods/footswitch/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     description = "Command line utlities for programming PCsensor and Scythe foot switches.";
     homepage    = "https://github.com/rgerganov/footswitch";
     license     = licenses.mit;
-    platforms   = platforms.linux;
+    platforms   = platforms.unix;
     maintainers = with maintainers; [ baloo ];
   };
 }
