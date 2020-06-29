From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/graphite: unmark test as broken
Date: Mon, 29 Jun 2020 09:48:30 +0000
Message-ID: <91756.patch.3c8762de8e5b@nixpkgs.nixlore.dev>
In-Reply-To: <91756@nixpkgs.nixlore.dev>
References: <91756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91756/commits/3c8762de8e5b3d67b127572cab2e2670b3c563b9
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/graphite.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/tests/graphite.nix b/nixos/tests/graphite.nix
index 71776a94cbd6..9b97d7b2e25b 100644
--- a/nixos/tests/graphite.nix
+++ b/nixos/tests/graphite.nix
@@ -1,11 +1,6 @@
 import ./make-test-python.nix ({ pkgs, ... } :
 {
   name = "graphite";
-  meta = {
-    # Fails on dependency `python-2.7-Twisted`'s test suite
-    # complaining `ImportError: No module named zope.interface`.
-    broken = true;
-  };
   nodes = {
     one =
       { ... }: {
