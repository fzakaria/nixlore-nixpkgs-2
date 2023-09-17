From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] protobuf: update meta
Date: Sun, 17 Sep 2023 12:00:44 +0000
Message-ID: <255658.patch.9e5fabaf13e8@nixpkgs.nixlore.dev>
In-Reply-To: <255658@nixpkgs.nixlore.dev>
References: <255658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255658/commits/9e5fabaf13e8d3f6c6f9c756e37bc803164d5a82
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic-v3-cmake.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
index d84540b8620e..5b5ab87bfcd5 100644
--- a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
@@ -104,8 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
       its internal RPC protocols and file formats.
     '';
     license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    homepage = "https://developers.google.com/protocol-buffers/";
+    platforms = lib.platforms.all;
+    homepage = "https://protobuf.dev/";
     maintainers = with lib.maintainers; [ jonringer ];
     mainProgram = "protoc";
   };
