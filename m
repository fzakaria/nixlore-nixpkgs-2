From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.croniter: 1.1.0 -> 1.2.0
Date: Wed, 19 Jan 2022 15:46:56 +0000
Message-ID: <155660.patch.52afdabd23ce@nixpkgs.nixlore.dev>
In-Reply-To: <155660@nixpkgs.nixlore.dev>
References: <155660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155660/commits/52afdabd23ce253199bd44b176f5c2a269cd95bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/croniter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
index d73ee597adc5..5dc91fba03ff 100644
--- a/pkgs/development/python-modules/croniter/default.nix
+++ b/pkgs/development/python-modules/croniter/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "croniter";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4023e4d18ced979332369964351e8f4f608c1f7c763e146b1d740002c4245247";
+    sha256 = "094422f6aeb9ed646714393503fa388afe4f846e110e1997fea5794e2085c2d7";
   };
 
   propagatedBuildInputs = [
