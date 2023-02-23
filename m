From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/teleport: make justinas the maintainer
Date: Thu, 23 Feb 2023 14:40:33 +0000
Message-ID: <217852.patch.e831a3da9883@nixpkgs.nixlore.dev>
In-Reply-To: <217852@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852/commits/e831a3da9883a3bd813d1ab2accaa9a85841461c
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/teleport.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
index 49adb2dd4a41..cdf762b12844 100644
--- a/nixos/tests/teleport.nix
+++ b/nixos/tests/teleport.nix
@@ -80,7 +80,7 @@ lib.concatMapAttrs
     "minimal_${name}" = makeTest {
       # minimal setup should always work
       name = "teleport-minimal-setup";
-      meta.maintainers = with pkgs.lib.maintainers; [ ymatsiuk ];
+      meta.maintainers = with pkgs.lib.maintainers; [ justinas ];
       nodes.minimal = minimal package;
 
       testScript = ''
@@ -93,7 +93,7 @@ lib.concatMapAttrs
     "basic_${name}" = makeTest {
       # basic server and client test
       name = "teleport-server-client";
-      meta.maintainers = with pkgs.lib.maintainers; [ ymatsiuk ];
+      meta.maintainers = with pkgs.lib.maintainers; [ justinas ];
       nodes = {
         server = server package;
         client = client package;
