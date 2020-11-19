From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small: add amazonImage
Date: Thu, 19 Nov 2020 22:48:09 +0000
Message-ID: <104323.patch.f80410d84b79@nixpkgs.nixlore.dev>
In-Reply-To: <104323@nixpkgs.nixlore.dev>
References: <104323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104323/commits/f80410d84b79fe400b0aec1dd4272972eee460f0
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixup breakage from #104193

(cherry picked from commit 1ef139f3b048bd7e419d0690e5c544588bc1c9bd)
---
 nixos/release-small.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 6da2c59cedd4..9b6716e89e02 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -28,7 +28,7 @@ let
 in rec {
 
   nixos = {
-    inherit (nixos') channel manual options iso_minimal dummy;
+    inherit (nixos') channel manual options iso_minimal amazonImage dummy;
     tests = {
       inherit (nixos'.tests)
         containers-imperative
