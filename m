From: "Moritz Hedtke" <13287984+mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "grub2: Properly disable zfs by default"
Date: Sat, 17 Apr 2021 13:30:47 +0000
Message-ID: <119708.patch.76f067ed61b1@nixpkgs.nixlore.dev>
In-Reply-To: <119708@nixpkgs.nixlore.dev>
References: <119708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119708/commits/76f067ed61b1a483660b22ec621f567664312190
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/2.0x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
index ad7a74e8137f..5b8e3c35d94c 100644
--- a/pkgs/tools/misc/grub/2.0x.nix
+++ b/pkgs/tools/misc/grub/2.0x.nix
@@ -6,7 +6,7 @@
 , runtimeShell
 , zfs ? null
 , efiSupport ? false
-, zfsSupport ? false
+, zfsSupport ? true
 , xenSupport ? false
 , kbdcompSupport ? false, ckbcomp
 }:
