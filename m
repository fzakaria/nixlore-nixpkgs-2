From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] temp commit will fixup
Date: Wed, 24 Nov 2021 16:48:39 +0000
Message-ID: <147272.patch.e6e0f8bc1837@nixpkgs.nixlore.dev>
In-Reply-To: <147272@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272/commits/e6e0f8bc183750704dd8c7abbec37b8ff86a588f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 3f541454986a..d0697356deea 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -545,8 +545,5 @@ fi
 
 
 if [[ "$action" = build-vm || "$action" = build-vm-with-bootloader ]]; then
-    cat 1>&3 2>&3 <<EOF
-
-Done.  The virtual machine can be started by running $(echo "${pathToConfig}/bin/"run-*-vm)
-EOF
+    msg "\nDone.  The virtual machine can be started by running $(echo \"${pathToConfig}/bin/\"run-*-vm)"
 fi
