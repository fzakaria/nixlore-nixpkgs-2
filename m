From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Revert "python: jq: 0.1.6 -> 1.0.2"
Date: Tue, 18 Aug 2020 08:44:25 +0000
Message-ID: <95738.patch.a40e6e1a610c@nixpkgs.nixlore.dev>
In-Reply-To: <95738@nixpkgs.nixlore.dev>
References: <95738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95738/commits/a40e6e1a610ccc747c7ff71dfd0995a63cf638ce
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d7230f4d610fed5435137a2c0c112de5fbb62e86.

A lot going on to build this
---
 pkgs/development/python-modules/jq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jq/default.nix b/pkgs/development/python-modules/jq/default.nix
index 9e3846090cd1..3f1941b2a2bd 100644
--- a/pkgs/development/python-modules/jq/default.nix
+++ b/pkgs/development/python-modules/jq/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "jq";
-  version = "1.0.2";
+  version = "0.1.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9fe6ce07bc8d209c385d8ba132a2971c69aef015103c46bea87a73a16c5ec147";
+    sha256 = "34bdf9f9e49e522e1790afc03f3584c6b57329215ea0567fb2157867d6d6f602";
   };
   patches = [ ./jq-py-setup.patch ];
 
