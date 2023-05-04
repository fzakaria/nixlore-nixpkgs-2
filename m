From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] chia-dev-tools: 1.2.0 -> 1.2.1
Date: Thu, 04 May 2023 09:08:37 +0000
Message-ID: <229854.patch.e2b683787475@nixpkgs.nixlore.dev>
In-Reply-To: <229854@nixpkgs.nixlore.dev>
References: <229854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229854/commits/e2b683787475d344892bddea9ab413dc611b894e
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/chia-dev-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/chia-dev-tools/default.nix b/pkgs/applications/blockchains/chia-dev-tools/default.nix
index f7043725d682..4dd0796f9668 100644
--- a/pkgs/applications/blockchains/chia-dev-tools/default.nix
+++ b/pkgs/applications/blockchains/chia-dev-tools/default.nix
@@ -6,13 +6,13 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "chia-dev-tools";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-3hNhIHswCzLNd3mc0FSPPLsPaAcWOZsED6HnAVkNccE=";
+    hash = "sha256-dfndXkThb+p5cAD30Wno753txI2cPIK4Jp+AMmQBLhk=";
   };
 
   postPatch = ''
