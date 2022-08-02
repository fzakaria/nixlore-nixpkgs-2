From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/system: resolve TODO
Date: Tue, 02 Aug 2022 12:13:30 +0000
Message-ID: <184809.patch.7c073f917ada@nixpkgs.nixlore.dev>
In-Reply-To: <184809@nixpkgs.nixlore.dev>
References: <184809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184809/commits/7c073f917ada8657440930d660c3f866d3344201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 25340825c4b5..2990afde3e9a 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -16,9 +16,6 @@ rec {
   */
   flakeExposed = import ./flake-systems.nix { };
 
-  # TODO(@sternenseemann): remove before 21.11
-  supported = throw "2022-05-23: Use lib.systems.flakeExposed instead of lib.systems.supported.hydra, as lib.systems.supported has been removed";
-
   # Elaborate a `localSystem` or `crossSystem` so that it contains everything
   # necessary.
   #
