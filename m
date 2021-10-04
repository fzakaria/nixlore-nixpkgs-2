From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-wormhole: add mainProgram meta
Date: Mon, 04 Oct 2021 09:27:59 +0000
Message-ID: <140463.patch.f148c3f9aecd@nixpkgs.nixlore.dev>
In-Reply-To: <140463@nixpkgs.nixlore.dev>
References: <140463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140463/commits/f148c3f9aecd261d2845b7144918bed70e78fd5c
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/magic-wormhole/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index 0d8b3a1ec070..abb9a04eaa48 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -62,5 +62,6 @@ buildPythonPackage rec {
     # https://github.com/NixOS/nixpkgs/issues/71826
     broken = isPy27;
     maintainers = with maintainers; [ asymmetric ];
+    mainProgram = "wormhole";
   };
 }
