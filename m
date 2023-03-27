From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zfsUnstable:_zfs-2.1.10-unstable-2023-03-15_?= =?utf-8?q?=E2=86=92_zfs-2.1.10-unstable-2023-03-24?=
Date: Mon, 27 Mar 2023 06:56:32 +0000
Message-ID: <223344.patch.6948996c22ce@nixpkgs.nixlore.dev>
In-Reply-To: <223344@nixpkgs.nixlore.dev>
References: <223344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223344/commits/6948996c22ce74231164d81560d2f53d345b145b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 5e5ec6d79312..c87332617793 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -250,10 +250,10 @@ in {
     # IMPORTANT: Always use a tagged release candidate or commits from the
     # zfs-<version>-staging branch, because this is tested by the OpenZFS
     # maintainers.
-    version = "2.1.10-staging-2023-03-15";
-    rev = "a5c469c5f380b09705ad0bee15e2ca7a5f78213c";
+    version = "2.1.10-staging-2023-03-24";
+    rev = "5219a2691e3b3de5b69bc3c97b8f58c272d6fe04";
 
-    sha256 = "sha256-CdPuyZMXFzANEdnsr/rB5ckkT8X5uziniY5vmRCKl1U=";
+    sha256 = "sha256-gn5EHikamach50h0p7HKwYlXc49yFHh6myUZBLOv+BY=";
 
     isUnstable = true;
   };
