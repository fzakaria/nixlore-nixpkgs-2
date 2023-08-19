From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] lib/systems: omit optExecFormat from triples
Date: Sat, 19 Aug 2023 01:19:18 +0000
Message-ID: <250073.patch.c67a8206f95a@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/c67a8206f95a20b92c11ee0d9575441b9722633f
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
 
