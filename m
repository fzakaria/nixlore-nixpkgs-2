From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zfsUnstable:_zfs-2.1.10-unstable-2023-03-15_?= =?utf-8?q?=E2=86=92_zfs-2.1.10-unstable-2023-03-17?=
Date: Mon, 27 Mar 2023 14:41:47 +0000
Message-ID: <223408.patch.ca389fed0012@nixpkgs.nixlore.dev>
In-Reply-To: <223408@nixpkgs.nixlore.dev>
References: <223408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223408/commits/ca389fed001228dab7b6eed693e3c1b6b5733aba
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 5e5ec6d79312..ff06c4634fe1 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -250,10 +250,10 @@ in {
     # IMPORTANT: Always use a tagged release candidate or commits from the
     # zfs-<version>-staging branch, because this is tested by the OpenZFS
     # maintainers.
-    version = "2.1.10-staging-2023-03-15";
-    rev = "a5c469c5f380b09705ad0bee15e2ca7a5f78213c";
+    version = "2.1.10-staging-2023-03-17";
+    rev = "345f8beb583534ba1f9afcc027437a2e9ba3c875";
 
-    sha256 = "sha256-CdPuyZMXFzANEdnsr/rB5ckkT8X5uziniY5vmRCKl1U=";
+    sha256 = "sha256-Gl6LZdFfPaliceAE//4NBWRq5KuKXDP4Bitk9sACScc=";
 
     isUnstable = true;
   };
