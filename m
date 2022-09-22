From: "Prata" <15230675+pvgmenegasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix for #192479
Date: Thu, 22 Sep 2022 20:48:16 +0000
Message-ID: <192481.patch.c4096fe1991e@nixpkgs.nixlore.dev>
In-Reply-To: <192481@nixpkgs.nixlore.dev>
References: <192481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192481/commits/c4096fe1991e8100dc076b2044ca9418c5a7351f
X-GitHub-Login: pvgmenegasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/192479
---
 .../installation/installing-from-other-distro.section.md      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index fa8806f791d5..e513329086ed 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -21,8 +21,8 @@ The first steps to all these are the same:
     Short version:
 
     ```ShellSession
-    $ curl -L https://nixos.org/nix/install | sh
-    $ . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
+    sh <(curl -L https://nixos.org/nix/install) --no-daemon && |  
+    . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
     ```
 
     More details in the [ Nix
