From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.icalendar: 4.0.6 -> 4.0.7
Date: Wed, 30 Sep 2020 19:21:58 +0000
Message-ID: <99191.patch.6404820abe15@nixpkgs.nixlore.dev>
In-Reply-To: <99191@nixpkgs.nixlore.dev>
References: <99191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99191/commits/6404820abe15890739fd876dbd10203af0cf9ac5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icalendar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
index 81c97a0ee48e..c8a3a09fd550 100644
--- a/pkgs/development/python-modules/icalendar/default.nix
+++ b/pkgs/development/python-modules/icalendar/default.nix
@@ -7,12 +7,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "4.0.6";
+  version = "4.0.7";
   pname = "icalendar";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "17wpvngxv9q333ng3hm4k1qhiafmzipr7l2liwny7ar24qiyfvvy";
+    sha256 = "0fc18d87f66e0b5da84fa731389496cfe18e4c21304e8f6713556b2e8724a7a4";
   };
 
   buildInputs = [ setuptools ];
