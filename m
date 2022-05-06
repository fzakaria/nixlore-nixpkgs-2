From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libuv: Add windows to list of supported platforms
Date: Fri, 06 May 2022 13:09:44 +0000
Message-ID: <171818.patch.dd3b9dc51983@nixpkgs.nixlore.dev>
In-Reply-To: <171818@nixpkgs.nixlore.dev>
References: <171818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171818/commits/dd3b9dc51983d77715ad1ca878be320089966b89
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 12f7f982c1df..1b18dd744d74 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     homepage    = "https://libuv.org/";
     changelog   = "https://github.com/libuv/libuv/blob/v${version}/ChangeLog";
     maintainers = with maintainers; [ cstrahan ];
-    platforms   = with platforms; linux ++ darwin;
+    platforms   = with platforms; linux ++ darwin ++ windows;
     license     = with licenses; [ mit isc bsd2 bsd3 cc-by-40 ];
   };
 
