From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild: add info about the list option
Date: Tue, 11 Jul 2023 21:07:50 +0000
Message-ID: <242926.patch.b60b175dfee6@nixpkgs.nixlore.dev>
In-Reply-To: <242926@nixpkgs.nixlore.dev>
References: <242926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242926/commits/b60b175dfee65bd24564ae50e47ab8b5f4db40db
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/manpages/nixos-rebuild.8 | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
index 64bbbee411d7..e94eed003476 100644
--- a/nixos/doc/manual/manpages/nixos-rebuild.8
+++ b/nixos/doc/manual/manpages/nixos-rebuild.8
@@ -10,7 +10,7 @@
 .Sh SYNOPSIS
 .Nm
 .Bro
-.Cm switch | boot | test | build | dry-build | dry-activate | edit | build-vm | build-vm-with-bootloader
+.Cm switch | boot | test | build | dry-build | dry-activate | edit | list | build-vm | build-vm-with-bootloader
 .Brc
 .br
 .Op Fl -upgrade | -upgrade-all
@@ -143,6 +143,12 @@ Opens
 .Pa configuration.nix
 in the default editor.
 .
+.It Cm list
+Lists all currently existing system generations. Logic is similar to that of:
+.Bd -literal -offset indent
+# nix-env --list-generations --profile /nix/var/nix/profiles/system
+.Ed
+.
 .It Cm build-vm
 Build a script that starts a NixOS virtual machine with the desired
 configuration. It leaves a symlink
