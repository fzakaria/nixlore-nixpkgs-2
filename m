From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] top-level/release-r.nix: disable x86_64-darwin
Date: Sat, 06 Nov 2021 00:24:25 +0000
Message-ID: <144820.patch.f7add18261df@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/f7add18261df368ee871f608700ec1437d7fe660
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-r.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-r.nix b/pkgs/top-level/release-r.nix
index d31e9ced22d5..4c715a7786d6 100644
--- a/pkgs/top-level/release-r.nix
+++ b/pkgs/top-level/release-r.nix
@@ -4,7 +4,7 @@
 
   $ hydra-eval-jobs -I . pkgs/top-level/release-r.nix
 */
-{ supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ] }:
+{ supportedSystems ? [ "x86_64-linux" "aarch64-linux" ] }:
 
 with import ./release-lib.nix { inherit supportedSystems; };
 
