From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/testing-python: remove unused `with pkgs;`
Date: Fri, 11 Nov 2022 15:08:00 +0000
Message-ID: <200712.patch.923e404389ea@nixpkgs.nixlore.dev>
In-Reply-To: <200712@nixpkgs.nixlore.dev>
References: <200712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200712/commits/923e404389eabf8f5b0d3bf83c115062a703ee7b
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This with statement has no users anymore and can safely be removed.
---
 nixos/lib/testing-python.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index d7204a2bc143..134d38f1b676 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -9,9 +9,6 @@
   # Modules to add to each VM
 , extraConfigurations ? [ ]
 }:
-
-with pkgs;
-
 let
   nixos-lib = import ./default.nix { inherit (pkgs) lib; };
 in
