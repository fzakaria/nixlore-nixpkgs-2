From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/services/misc/nix-daemon.nix
Date: Wed, 27 Jul 2022 08:00:29 +0000
Message-ID: <183076.patch.900ea488e5c1@nixpkgs.nixlore.dev>
In-Reply-To: <183076@nixpkgs.nixlore.dev>
References: <183076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183076/commits/900ea488e5c141160c45995d421454ccab0eb98c
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index c3d5cc7370f5..a899d81e566b 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -234,7 +234,7 @@ in
               example = "ssh-ng";
               description = lib.mdDoc ''
                 The protocol used for communicating with the build machine.
-                Use <literal>ssh-ng</literal> if your remote builder and your
+                Use `ssh-ng` if your remote builder and your
                 local Nix version support that improved protocol.
               '';
             };
