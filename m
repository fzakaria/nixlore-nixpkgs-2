From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.channels-redis: 3.4.1 -> 4.0.0
Date: Fri, 07 Oct 2022 18:29:34 +0000
Message-ID: <194959.patch.6beb9358d3ed@nixpkgs.nixlore.dev>
In-Reply-To: <194959@nixpkgs.nixlore.dev>
References: <194959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194959/commits/6beb9358d3ed08658c94c484dfc960c9e3514670
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/channels-redis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/channels-redis/default.nix b/pkgs/development/python-modules/channels-redis/default.nix
index 6ee3dc340c63..f28a7894c5f5 100644
--- a/pkgs/development/python-modules/channels-redis/default.nix
+++ b/pkgs/development/python-modules/channels-redis/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "channels-redis";
-  version = "3.4.1";
+  version = "4.0.0";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit version;
     pname = "channels_redis";
-    sha256 = "sha256-eOSi8rKnRP5ah4SOw2te5J9SLGgIzv5sWDZj0NUx+qg=";
+    sha256 = "sha256-EiQU8p9SX3ueDJ1Zzc/E3BsO7LoW+7ahwj8dm1j0ncs=";
   };
 
   buildInputs = [ redis hiredis ];
