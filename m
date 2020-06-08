From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra-unstable: 2020-04-16 -> 2020-06-06
Date: Mon, 08 Jun 2020 13:10:04 +0000
Message-ID: <89805.patch.458ed118c981@nixpkgs.nixlore.dev>
In-Reply-To: <89805@nixpkgs.nixlore.dev>
References: <89805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89805/commits/458ed118c981988692eb2ab42830c5eed011b9e2
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index f9a50dd0ea0e..2a5d8be0a94c 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -24,12 +24,12 @@
   # so when having an older version, `pkgs.hydra-migration` should be deployed first.
 
   hydra-unstable = callPackage ./common.nix {
-    version = "2020-04-16";
+    version = "2020-06-06";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "hydra";
-      rev = "87837f1d82904bf48e11b5641258b6be2f663c3b";
-      sha256 = "1vs3lyfyafsl7wbpmycv7c3n9n2rkrswp65msb6q1iskgpvr96d5";
+      rev = "6168e7fa44cb1a648e18c7a94e2e08fa72d6e1c0";
+      sha256 = "1my6swa9kb69q85z0iwbw5biqdgs7pgrvh20pgwjk734ra25kkv4";
     };
     nix = nixFlakes;
     tests = {
