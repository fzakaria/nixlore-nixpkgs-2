From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.builder: Recommend graceful shutdowns
Date: Sat, 31 Dec 2022 16:52:59 +0000
Message-ID: <208524.patch.ac671e3c812d@nixpkgs.nixlore.dev>
In-Reply-To: <208524@nixpkgs.nixlore.dev>
References: <208524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208524/commits/ac671e3c812d2d6bdf2485ee1dcc1e095a8fde07
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… to prevent the builder from getting corrupted
---
 doc/builders/special/darwin-builder.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index 205db14347aa..44d0e134bcde 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -38,8 +38,8 @@ Run 'nixos-help' for the NixOS manual.
 nixos login:
 ```
 
-> Note: When you need to stop the VM, type `Ctrl`-`a` + `c` to open the `qemu`
-> prompt and then type `quit` followed by `Enter`
+> Note: When you need to gracefully shut down the VM, type `Ctrl`-`a` + `c` to
+> open the `qemu` prompt and then type `system_powerdown` followed by `Enter`
 
 To delegate builds to the remote builder, add the following options to your
 `nix.conf` file:
