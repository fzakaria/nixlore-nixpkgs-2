From: "Finn Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roswell: change platform to unix
Date: Thu, 21 Jul 2022 08:43:00 +0000
Message-ID: <182315.patch.19326e453b11@nixpkgs.nixlore.dev>
In-Reply-To: <182315@nixpkgs.nixlore.dev>
References: <182315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182315/commits/19326e453b1174aa5d494acb5bc2eaef5d6ef187
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/roswell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/roswell/default.nix b/pkgs/development/tools/roswell/default.nix
index 89c2745e33e6..50f074a266d5 100644
--- a/pkgs/development/tools/roswell/default.nix
+++ b/pkgs/development/tools/roswell/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Roswell is a Lisp implementation installer/manager, launcher, and much more";
     license = licenses.mit;
     maintainers = with maintainers; [ hiro98 ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     homepage = "https://github.com/roswell/roswell";
     mainProgram = "ros";
   };
