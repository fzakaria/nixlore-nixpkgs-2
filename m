From: =?utf-8?q?R=C3=A9my_Gr=C3=BCnblatt?= <42433779+rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasm: Fix the source URL
Date: Wed, 21 Jul 2021 08:19:34 +0000
Message-ID: <130911.patch.e46c0fb4021b@nixpkgs.nixlore.dev>
In-Reply-To: <130911@nixpkgs.nixlore.dev>
References: <130911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130911/commits/e46c0fb4021be4751a67b121c67f4049766ed296
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rasm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rasm/default.nix b/pkgs/development/compilers/rasm/default.nix
index 0feaabc92e62..0f617d0f6618 100644
--- a/pkgs/development/compilers/rasm/default.nix
+++ b/pkgs/development/compilers/rasm/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "0.117";
 
   src = fetchurl {
-    url = "www.roudoudou.com/export/cpc/rasm/${pname}_v0117_src.zip";
+    url = "http://www.roudoudou.com/export/cpc/rasm/${pname}_v0117_src.zip";
     sha256 = "1hwily4cfays59qm7qd1ax48i7cpbxhs5l9mfpyn7m2lxsfqrl3z";
   };
 
