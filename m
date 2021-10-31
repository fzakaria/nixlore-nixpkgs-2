From: "Peter Willemsen" <peter@codebuffet.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Removed obvious comment
Date: Sun, 31 Oct 2021 11:42:15 +0000
Message-ID: <143981.patch.b45b4b016027@nixpkgs.nixlore.dev>
In-Reply-To: <143981@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981/commits/b45b4b016027793ccfdcaa532ab0df97e3d5f8fc
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/system/boot/luksroot.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index ed54648cbb19..4be3bdbcfa43 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -442,7 +442,6 @@ let
           ${f2lopen} --salt string:$passphrase &
           f2lopen_pid=$!
           echo -n $fido_pin > ${fifo_tmp_fido_pin}
-          # Clean up after ourselves
           unset fido_pin
           rm ${fifo_tmp_fido_pin}
           # Wait for the key to open the disk
