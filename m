From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/fenics: fix name of machine/node in script
Date: Thu, 31 Mar 2022 23:08:46 +0000
Message-ID: <166728.patch.5103761e59a5@nixpkgs.nixlore.dev>
In-Reply-To: <166728@nixpkgs.nixlore.dev>
References: <166728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166728/commits/5103761e59a5a6eaf1bcc786568553a7cddd2def
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails for now.
---
 nixos/tests/fenics.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/fenics.nix b/nixos/tests/fenics.nix
index f0a8c32c7cd8..1d182cfc4499 100644
--- a/nixos/tests/fenics.nix
+++ b/nixos/tests/fenics.nix
@@ -44,6 +44,6 @@ in
     { nodes, ... }:
     ''
       start_all()
-      node1.succeed("${fenicsScript}")
+      fenicsnode.succeed("${fenicsScript}")
     '';
 })
