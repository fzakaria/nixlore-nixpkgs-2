From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.sql-formatter: 4.0.2 -> 6.0.0
Date: Thu, 12 May 2022 03:13:26 +0000
Message-ID: <172651.patch.065238648063@nixpkgs.nixlore.dev>
In-Reply-To: <172651@nixpkgs.nixlore.dev>
References: <172651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172651/commits/065238648063ea92e8ba2851f0223b8871246830
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 8f949d7d7813..a86b31fa8ae8 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -124418,10 +124418,10 @@ in
   sql-formatter = nodeEnv.buildNodePackage {
     name = "sql-formatter";
     packageName = "sql-formatter";
-    version = "4.0.2";
+    version = "6.0.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/sql-formatter/-/sql-formatter-4.0.2.tgz";
-      sha512 = "R6u9GJRiXZLr/lDo8p56L+OyyN2QFJPCDnsyEOsbdIpsnDKL8gubYFo7lNR7Zx7hfdWT80SfkoVS0CMaF/DE2w==";
+      url = "https://registry.npmjs.org/sql-formatter/-/sql-formatter-6.0.0.tgz";
+      sha512 = "ZEo2w6BsVvxGBHGMkIR5QjtsiqTeft6uVx2AasoVAL0CWpPLEDYNttyWuQceAfdm66yJrp/uCI1xvguWVlTAFg==";
     };
     dependencies = [
       sources."argparse-2.0.1"
