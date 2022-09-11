From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.bitcoin-utils-fork-minimal: 0.4.11.4 -> 0.4.11.6
Date: Sun, 11 Sep 2022 20:49:58 +0000
Message-ID: <190847.patch.0199aaa4fba8@nixpkgs.nixlore.dev>
In-Reply-To: <190847@nixpkgs.nixlore.dev>
References: <190847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190847/commits/0199aaa4fba81358a25e8b2340c7ca6ef6b207b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitcoin-utils-fork-minimal/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix b/pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix
index 868641641fc9..c548ce0bbf32 100644
--- a/pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix
+++ b/pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "bitcoin-utils-fork-minimal";
-  version = "0.4.11.4";
+  version = "0.4.11.6";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-n3tEQkl6KBAno4LY67lZme3TIvsm35VA2yyfWYuIE1c=";
+    hash = "sha256-DzibvC8qr/5ync59cfFB7tBmZWkPs/hKh+e5OC4lcEw=";
   };
 
   propagatedBuildInputs = [
