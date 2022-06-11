From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.asf-search: 3.0.6 -> 3.2.2
Date: Sat, 11 Jun 2022 09:45:07 +0000
Message-ID: <177269.patch.be8b3c48ba1b@nixpkgs.nixlore.dev>
In-Reply-To: <177269@nixpkgs.nixlore.dev>
References: <177269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177269/commits/be8b3c48ba1ba3fdda088131361adf0ade7d3467
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asf-search/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
index b868b5f13628..949d1877f1ed 100644
--- a/pkgs/development/python-modules/asf-search/default.nix
+++ b/pkgs/development/python-modules/asf-search/default.nix
@@ -2,13 +2,13 @@
 
 buildPythonPackage rec {
   pname = "asf_search";
-  version = "3.0.6";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "asfadmin";
     repo = "Discovery-asf_search";
-    rev = "v${version}";
-    sha256 = "1jzah2l1db1p2mv59w9qf0x3a9hk6s5rzy0jnp2smsddvyxfwcyn";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-9fJp4P2cD11ppU80Av/aJOcqpaBwuYgdWWBTMo/HCeo=";
   };
 
   propagatedBuildInputs = [ pytz shapely importlib-metadata requests python-dateutil ];
