From: "Holger Amann" <holger@nextjournal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright: filx build on darwin
Date: Tue, 11 Apr 2023 08:44:47 +0000
Message-ID: <225708.patch.d5f80b3a6e55@nixpkgs.nixlore.dev>
In-Reply-To: <225708@nixpkgs.nixlore.dev>
References: <225708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225708/commits/d5f80b3a6e55a8ae499dc34bf4edd711de62ae72
X-GitHub-Login: hamann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/playwright/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index 71d50c67f7ca..99626c997b3f 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -87,7 +87,7 @@ let
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
       outputHash = {
-        x86_64-darwin = "0z2kww4iby1izkwn6z2ai94y87bkjvwak8awdmjm8sgg00pa9l1a";
+        x86_64-darwin = "08qnb07d93h0rvp72ywan8isl9n0c2027viaymp807aavr3nnfjg";
       }.${system} or throwSystem;
     } ''
       export PLAYWRIGHT_BROWSERS_PATH=$out
