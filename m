From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/38] haskellPackages.hadolint: reflect dependency hackage updates
Date: Thu, 02 Dec 2021 23:54:11 +0000
Message-ID: <148359.patch.016839f1db55@nixpkgs.nixlore.dev>
In-Reply-To: <148359@nixpkgs.nixlore.dev>
References: <148359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148359/commits/016839f1db551a507084370a067e32a48fef9b73
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ef13c924efa0..897694b9baa9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2097,10 +2097,10 @@ EOT
 
   # Jailbreak isn't sufficient, but this is ok as it's a leaf package.
   hadolint = super.hadolint.overrideScope (self: super: {
-    language-docker = self.language-docker_10_3_0;
-    hspec = dontCheck self.hspec_2_9_1;
-    hspec-core = dontCheck self.hspec-core_2_9_1;
-    hspec-discover = dontCheck self.hspec-discover_2_9_1;
+    language-docker = self.language-docker_10_4_0;
+    hspec = dontCheck self.hspec_2_9_2;
+    hspec-core = dontCheck self.hspec-core_2_9_2;
+    hspec-discover = dontCheck self.hspec-discover_2_9_2;
     colourista = doJailbreak super.colourista;
   });
 
