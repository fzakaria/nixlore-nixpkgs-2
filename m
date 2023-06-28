From: "iliana etaoin" <iliana@buttslol.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] libtapi: correct license metadata
Date: Wed, 28 Jun 2023 03:44:33 +0000
Message-ID: <240257.patch.9fe79a86b45f@nixpkgs.nixlore.dev>
In-Reply-To: <240257@nixpkgs.nixlore.dev>
References: <240257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240257/commits/9fe79a86b45f305bf705847a3860e83e46913c49
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tpoechtrager/apple-libtapi/blob/664b8414f89612f2dfd35a9b679c345aa5389026/LICENSE.APPLE-LIBTAPI.txt
https://github.com/apple-oss-distributions/tapi/blob/main/LICENSE.TXT
---
 pkgs/os-specific/darwin/libtapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/libtapi/default.nix b/pkgs/os-specific/darwin/libtapi/default.nix
index d109e0edcbd8..79c159e0635c 100644
--- a/pkgs/os-specific/darwin/libtapi/default.nix
+++ b/pkgs/os-specific/darwin/libtapi/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Replaces the Mach-O Dynamic Library Stub files in Apple's SDKs to reduce the size";
     homepage = "https://github.com/tpoechtrager/apple-libtapi";
-    license = licenses.apsl20;
+    license = licenses.ncsa;
     maintainers = with maintainers; [ matthewbauer ];
   };
 }
