From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] lib/systems/parse.nix: remove commented-out obsolete attribute
Date: Wed, 31 May 2023 16:54:16 +0000
Message-ID: <235230.patch.62b5c357c7c8@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/62b5c357c7c8b7252eb4ea429020ab1e7730ef80
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 185a36af0f98..f45d402d3e06 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -590,7 +590,6 @@ rec {
         cpu = cpu.name;
         vendor = vendor.name;
         kernel = kernelName kernel;
-        #inherit optExecFormat;
         abi = abi.name;
       };
 
