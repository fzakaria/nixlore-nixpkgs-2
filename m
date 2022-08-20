From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pyswitchbot: 0.18.11 -> 0.18.12
Date: Sat, 20 Aug 2022 06:38:08 +0000
Message-ID: <187548.patch.7e3fd698581f@nixpkgs.nixlore.dev>
In-Reply-To: <187548@nixpkgs.nixlore.dev>
References: <187548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187548/commits/7e3fd698581fb9d1828f13e02739c6ec98066244
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyswitchbot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index f78c2862102c..76b6fc9a21ff 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "pyswitchbot";
-  version = "0.18.11";
+  version = "0.18.12";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
