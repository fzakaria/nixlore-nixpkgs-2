From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readarr: 0.3.6.2232 -> 0.3.7.2260
Date: Tue, 10 Oct 2023 07:34:45 +0000
Message-ID: <260166.patch.29114b9175b7@nixpkgs.nixlore.dev>
In-Reply-To: <260166@nixpkgs.nixlore.dev>
References: <260166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260166/commits/29114b9175b7fb61eac0d6417b40a356a5c409ae
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/readarr/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/readarr/default.nix b/pkgs/servers/readarr/default.nix
index 74dc9acfc982..4947a1039a81 100644
--- a/pkgs/servers/readarr/default.nix
+++ b/pkgs/servers/readarr/default.nix
@@ -8,13 +8,13 @@ let
     x86_64-darwin = "x64";
   }."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   hash = {
-    x64-linux_hash = "sha256-H48WjqRAG7I+IPhCANuJ137IwCXkTa5vrfh5Wm4tOyE=";
-    arm64-linux_hash = "sha256-lBclZfdYuI/ICgEpnekxNdMB6lvsJfK6Wzf/mMmtafU=";
-    x64-osx_hash = "sha256-1UUK0xU0WdLMjkbIEWVqpwa74tir9CkTSq63uqq9ygY=";
+    x64-linux_hash = "sha256-K6kY0o41hDZqHh2CqZPLY7iE8WK0C2pRyhGXfLK2re8=";
+    arm64-linux_hash = "sha256-7E2cIo4sMGQQGPCEbNIeWhzwunzKtkLs8a+OMoUUmzI=";
+    x64-osx_hash = "sha256-b+NIP4PS/V3zv/CRS9y9hwbhLd1Vxn6cMXE42Res0R8=";
   }."${arch}-${os}_hash";
 in stdenv.mkDerivation rec {
   pname = "readarr";
-  version = "0.3.6.2232";
+  version = "0.3.7.2260";
 
   src = fetchurl {
     url = "https://github.com/Readarr/Readarr/releases/download/v${version}/Readarr.develop.${version}.${os}-core-${arch}.tar.gz";
