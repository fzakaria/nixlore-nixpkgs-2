From: "Tom Davidson" <tomdavidson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update dprint version to most recent
Date: Wed, 30 Nov 2022 05:18:31 +0000
Message-ID: <203713.patch.87cae4f4cef0@nixpkgs.nixlore.dev>
In-Reply-To: <203713@nixpkgs.nixlore.dev>
References: <203713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203713/commits/87cae4f4cef0e4a91b6403feb054c71251e7d7d7
X-GitHub-Login: tomdavidson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of important changes over the last dozen releases.
The updated checksum may not be correct, it is taken from the github release page and its not clear that this is correct.
---
 pkgs/development/tools/dprint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/dprint/default.nix b/pkgs/development/tools/dprint/default.nix
index a111cbb8744a..30e80eff99d7 100644
--- a/pkgs/development/tools/dprint/default.nix
+++ b/pkgs/development/tools/dprint/default.nix
@@ -2,11 +2,11 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "dprint";
-  version = "0.28.0";
+  version = "0.33.0";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "sha256-MGAkjjP6efdME4SncV18aLOOC4XxWutaYTINSIRCSp0=";
+    sha256 = "sha256-77c52e21df129e96a7860163029e267f38e705bc7be014b79668ad15f6e0c8e2=";
   };
 
   cargoSha256 = "sha256-k2BrkdLRFmppQcPm2dkbQIOlmIv/jsfwD8S/rsLxm+0=";
