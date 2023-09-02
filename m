From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zfsUnstable:_2.1.13-unstable-2023-08-02_=E2=86=92_2?= =?utf-8?q?.1.13-unstable-2023-09-12?=
Date: Sat, 02 Sep 2023 11:04:26 +0000
Message-ID: <252922.patch.04816d1d0521@nixpkgs.nixlore.dev>
In-Reply-To: <252922@nixpkgs.nixlore.dev>
References: <252922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252922/commits/04816d1d052188622bf9630bd2ea5c67e490bfc9
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index 1bb882de71251..b24b4cee504db 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -23,10 +23,10 @@ callPackage ./generic.nix args {
   # IMPORTANT: Always use a tagged release candidate or commits from the
   # zfs-<version>-staging branch, because this is tested by the OpenZFS
   # maintainers.
-  version = "2.1.13-unstable-2023-08-02";
-  rev = "245850b66c1e93ec19744ca55aae143d007d2c32";
+  version = "2.1.13-unstable-2023-09-12";
+  rev = "f1e67cc8f53dbb848d31bc6aa5ddbb88d0163d4d";
 
-  sha256 = "TtgKV02W8OfU6hssULF/IoFXAPHBTvTKXn5hJ/RGAc0=";
+  sha256 = "JsLsTWnavgaxqXb3lJ10ZBqR5t6oB82w4B5wh0jGJ8c=";
 
   isUnstable = true;
 }
