From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] lib/systems: omit optExecFormat from triples
Date: Mon, 14 Aug 2023 10:14:44 +0000
Message-ID: <249090.patch.4577d3ef0855@nixpkgs.nixlore.dev>
In-Reply-To: <249090@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090/commits/4577d3ef0855563c43cb912000f96a05ce0898ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnu-config doesn't include this.
---
 lib/systems/parse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index b0f20365883f..f76434a320e4 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -520,7 +520,7 @@ rec {
         cpu = cpu.name;
         vendor = vendor.name;
         kernel = kernelName kernel;
-        inherit optExecFormat;
+        #inherit optExecFormat;
         abi = abi.name;
       };
 
