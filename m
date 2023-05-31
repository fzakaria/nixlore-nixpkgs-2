From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/33] lib/systems: omit optExecFormat from triples
Date: Wed, 31 May 2023 16:54:00 +0000
Message-ID: <235230.patch.dc332ea6362a@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/dc332ea6362aa29251339c74f90ba988af710d18
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnu-config doesn't include this.
---
 lib/systems/parse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 3cf12f773167..a2e3efdeca54 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -529,7 +529,7 @@ rec {
         cpu = cpu.name;
         vendor = vendor.name;
         kernel = kernelName kernel;
-        inherit optExecFormat;
+        #inherit optExecFormat;
         abi = abi.name;
       };
 
