From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3llo: use ruby 3.1
Date: Sat, 13 May 2023 22:50:26 +0000
Message-ID: <231751.patch.03c44f43f907@nixpkgs.nixlore.dev>
In-Reply-To: <231751@nixpkgs.nixlore.dev>
References: <231751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231751/commits/03c44f43f90769a551e16d97b75662147cc873cd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ruby 3.0 package is affected by the openssl_1_1 eol in 2023/09.
---
 pkgs/tools/misc/3llo/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/3llo/default.nix b/pkgs/tools/misc/3llo/default.nix
index 3053af18cde4..8515849f3a9e 100644
--- a/pkgs/tools/misc/3llo/default.nix
+++ b/pkgs/tools/misc/3llo/default.nix
@@ -1,8 +1,7 @@
-{ lib, ruby_3_0, bundlerApp, fetchpatch }:
+{ lib, bundlerApp }:
 
 bundlerApp {
   pname = "3llo";
-  ruby = ruby_3_0;
 
   gemdir  = ./.;
 
