From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.google-cloud-trace: 1.3.3 -> 1.3.4
Date: Fri, 01 Oct 2021 04:43:15 +0000
Message-ID: <140113.patch.6acc727d4af8@nixpkgs.nixlore.dev>
In-Reply-To: <140113@nixpkgs.nixlore.dev>
References: <140113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140113/commits/6acc727d4af8d92ab1eea1fee1f7f4ea8cfbbd72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/google-cloud-trace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-trace/default.nix b/pkgs/development/python-modules/google-cloud-trace/default.nix
index b77e71fdf479..662be1ec0ddc 100644
--- a/pkgs/development/python-modules/google-cloud-trace/default.nix
+++ b/pkgs/development/python-modules/google-cloud-trace/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-trace";
-  version = "1.3.3";
+  version = "1.3.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "6635ddbc90a4eeabaae3885dff13e9169b87c3ac934209ce6db46bfbf0925afb";
+    sha256 = "ee58d894c1ad9bccb5a4183151884187e430b1f5550faec000b80b60d3a792ec";
   };
 
   propagatedBuildInputs = [ google-api-core google-cloud-core proto-plus ];
