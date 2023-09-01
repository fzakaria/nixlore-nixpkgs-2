From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egglog: unstable-2023-08-23 -> unstable-2023-08-29
Date: Fri, 01 Sep 2023 20:34:44 +0000
Message-ID: <252841.patch.e90c4d8d0153@nixpkgs.nixlore.dev>
In-Reply-To: <252841@nixpkgs.nixlore.dev>
References: <252841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252841/commits/e90c4d8d01539239a73298fa0a223cc33f436ad5
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/egraphs-good/egglog/compare/9e530381961a59524f2bbacd89973575b4e036d8...c83fc750878755eb610a314da90f9273b3bfe25d
---
 pkgs/applications/science/logic/egglog/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/egglog/default.nix b/pkgs/applications/science/logic/egglog/default.nix
index c2e46c6801b24..d594034333705 100644
--- a/pkgs/applications/science/logic/egglog/default.nix
+++ b/pkgs/applications/science/logic/egglog/default.nix
@@ -5,13 +5,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "egglog";
-  version = "unstable-2023-08-23";
+  version = "unstable-2023-08-29";
 
   src = fetchFromGitHub {
     owner = "egraphs-good";
     repo = "egglog";
-    rev = "9e530381961a59524f2bbacd89973575b4e036d8";
-    hash = "sha256-xzfa1Z7ibSO4D5zpprC7heaswA7Be5Qmb81XoDwANqw=";
+    rev = "c83fc750878755eb610a314da90f9273b3bfe25d";
+    hash = "sha256-bo3LU7WQ7WWnyL4EVOpzxxSFioXTozCSQFIFXyoxKLg=";
   };
 
   cargoLock = {
