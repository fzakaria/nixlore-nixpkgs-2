From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fwupd: remove pandoc dependency, it was removed upstream.
Date: Thu, 30 Mar 2023 14:39:30 +0000
Message-ID: <223917.patch.17faa50b5d76@nixpkgs.nixlore.dev>
In-Reply-To: <223917@nixpkgs.nixlore.dev>
References: <223917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223917/commits/17faa50b5d76e12e10a03e35ac54b843ce15b2d1
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/fwupd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
index 4e1344cc2411..307b34a8b4ec 100644
--- a/pkgs/os-specific/linux/firmware/fwupd/default.nix
+++ b/pkgs/os-specific/linux/firmware/fwupd/default.nix
@@ -27,7 +27,6 @@
 , ninja
 , gcab
 , gnutls
-, pandoc
 , protobufc
 , python3
 , wrapGAppsNoGuiHook
@@ -170,7 +169,6 @@ stdenv.mkDerivation (finalAttrs: {
     valgrind
     gcab
     gnutls
-    pandoc
     protobufc # for protoc
     python
     wrapGAppsNoGuiHook
