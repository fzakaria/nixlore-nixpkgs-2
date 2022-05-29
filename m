From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] as requested https://github.com/NixOS/nixpkgs/pull/175341/files#r884945029
Date: Sun, 29 May 2022 19:28:54 +0000
Message-ID: <175341.patch.a3a8eb0b7666@nixpkgs.nixlore.dev>
In-Reply-To: <175341@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341/commits/a3a8eb0b7666f343e32db38123f9f8ac022c2016
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d9d0918c1cc6..2debb20c231a 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -6,7 +6,7 @@ rec {
   parse = import ./parse.nix { inherit lib; };
   inspect = import ./inspect.nix { inherit lib; };
   platforms = import ./platforms.nix { inherit lib; };
-  examples = import ./examples.nix { inherit lib; };
+  examples = import ./all.nix { inherit lib; };
   architectures = import ./architectures.nix { inherit lib; };
 
   /* List of all Nix system doubles the nixpkgs flake will expose the package set
