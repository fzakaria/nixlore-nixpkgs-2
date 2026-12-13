From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2n-tls: 1.7.14 -> 1.7.16
Date: Sun, 13 Dec 2026 02:12:28 +0000
Message-ID: <601637.patch.bdb556b9e467@nixpkgs.nixlore.dev>
In-Reply-To: <601637@nixpkgs.nixlore.dev>
References: <601637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601637/commits/bdb556b9e4676082f79d7ec6904695c744a84c51
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog 1.7.15: https://github.com/aws/s2n-tls/releases/tag/v1.7.15
changelog 1.7.16: https://github.com/aws/s2n-tls/releases/tag/v1.7.16
diff: https://github.com/aws/s2n-tls/compare/v1.7.14...v1.7.16
---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 9fb360fc06f1..dcbd5c4f8fa5 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "s2n-tls";
-  version = "1.7.14";
+  version = "1.7.16";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GkRkhfOZsUn35A7S0EExxNcsVN5nudhdgKuEhfJto+w=";
+    hash = "sha256-eDDs8rhSbI+JMTenWIC7la2BA+OYso5UDbAMAAcA2Js=";
   };
 
   outputs = [
