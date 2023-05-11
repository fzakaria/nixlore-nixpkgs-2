From: "Tomas Drtina" <tm.drtina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] redpanda-server: bump abseil-cpp pin
Date: Thu, 11 May 2023 12:59:43 +0000
Message-ID: <231286.patch.1b21adf8c4f7@nixpkgs.nixlore.dev>
In-Reply-To: <231286@nixpkgs.nixlore.dev>
References: <231286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231286/commits/1b21adf8c4f7de01e41cfb8d3cf626c99a859351
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/redpanda/server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/redpanda/server.nix b/pkgs/servers/redpanda/server.nix
index fc6068a2d6ab..fa86b5437c86 100644
--- a/pkgs/servers/redpanda/server.nix
+++ b/pkgs/servers/redpanda/server.nix
@@ -1,4 +1,4 @@
-{ abseil-cpp_202103
+{ abseil-cpp_202206
 , avro-cpp
 , callPackage
 , ccache
@@ -91,7 +91,7 @@ llvmPackages_14.stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    abseil-cpp_202103
+    abseil-cpp_202206
     avro-cpp
     base64
     crc32c
