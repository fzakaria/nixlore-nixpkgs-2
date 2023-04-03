From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnstwist: 20221213 -> 20230402
Date: Mon, 03 Apr 2023 17:10:17 +0000
Message-ID: <224498.patch.3bd29fe75047@nixpkgs.nixlore.dev>
In-Reply-To: <224498@nixpkgs.nixlore.dev>
References: <224498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224498/commits/3bd29fe7504735a7790ad2ed130890ad2c3418ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elceef/dnstwist/compare/refs/tags/20221213...20230402

Changelog: https://github.com/elceef/dnstwist/releases/tag/20230402
---
 pkgs/tools/networking/dnstwist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/dnstwist/default.nix b/pkgs/tools/networking/dnstwist/default.nix
index 3c70713bedbc..a3a0079c9e6d 100644
--- a/pkgs/tools/networking/dnstwist/default.nix
+++ b/pkgs/tools/networking/dnstwist/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dnstwist";
-  version = "20221213";
+  version = "20230402";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "elceef";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-xYZGrlrEdot2l1SkXcT2IbeRWouaN6C+WwbBSHXhAtw=";
+    hash = "sha256-WZj33QpiRo4C1p18Y/S6YQtCu7154w78HQZQsxV7QJ4=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
