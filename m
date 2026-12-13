From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 161.0.1-1 -> 162.0-1
Date: Sun, 13 Dec 2026 19:51:58 +0000
Message-ID: <601983.patch.d1894ff81cd8@nixpkgs.nixlore.dev>
In-Reply-To: <601983@nixpkgs.nixlore.dev>
References: <601983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601983/commits/d1894ff81cd8e907e2b25e545ee6baf616d05d96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 70a21bc7640f..1b28458ba1ef 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "161.0.1-1";
+  version = "162.0-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-ZKt7rjbU7QocI7lv5DNLQqvnu8BXM4mKpYIvleteXtY=";
-        aarch64-linux = "sha256-jic+Gc3WzhtL9fSHwdmPTChU5z2ln/bN0M9MsxKZlFI=";
+        x86_64-linux = "sha256-rU9OrOxji5ePG2ZL/iBVe59RJro83yTDmwb2eWPC1LU=";
+        aarch64-linux = "sha256-C7GBFTr7S2/I7JeISZAPdkZJHbsOW4NAtxVF/qd/UzA=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
