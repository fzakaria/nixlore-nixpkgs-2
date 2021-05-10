From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spandsp: build on darwin
Date: Mon, 10 May 2021 13:06:32 +0000
Message-ID: <122447.patch.49b05e41a1f0@nixpkgs.nixlore.dev>
In-Reply-To: <122447@nixpkgs.nixlore.dev>
References: <122447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122447/commits/49b05e41a1f0ecaa5a0e5db8ad87690e48133fb2
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spandsp/3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/spandsp/3.nix b/pkgs/development/libraries/spandsp/3.nix
index b3522afdf860..519819e7e79e 100644
--- a/pkgs/development/libraries/spandsp/3.nix
+++ b/pkgs/development/libraries/spandsp/3.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A portable and modular SIP User-Agent with audio and video support";
     homepage = "https://github.com/freeswitch/spandsp";
-    platforms = with lib.platforms; linux;
+    platforms = with lib.platforms; unix;
     maintainers = with lib.maintainers; [ ajs124 ];
     license = lib.licenses.gpl2;
   };
