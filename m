From: "InternetUnexplorer" <internetunexplorer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kwin-lowlatency: rename o to oldAttrs
Date: Sun, 10 Jan 2021 23:32:25 +0000
Message-ID: <108987.patch.c5bed7468f69@nixpkgs.nixlore.dev>
In-Reply-To: <108987@nixpkgs.nixlore.dev>
References: <108987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108987/commits/c5bed7468f690cbde966659683a85ebb352596d6
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix
index b4395035b7a3..d1190abd4828 100644
--- a/pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix
+++ b/pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix
@@ -3,10 +3,10 @@
 let
   pname = "kwin-lowlatency";
   version = "5.20.5";
-in kwin.overrideAttrs (o: {
+in kwin.overrideAttrs (oldAttrs: {
   name = "${pname}-${version}";
 
-  patches = (o.patches or [ ]) ++ [
+  patches = (oldAttrs.patches or [ ]) ++ [
     (fetchpatch {
       url = "https://tildearrow.org/storage/kwin-lowlatency/kwin-lowlatency-${version}.patch";
       sha256 = "14lzv38kkypqjwgdcd8f7lm7366y7cj08l3lh8qq1b49pza0zb2w";
