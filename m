From: "Thibault Gagnaux" <thibault.gagnaux@bit.admin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemminx: disable flaky test
Date: Thu, 28 Sep 2023 07:10:27 +0000
Message-ID: <257784.patch.49c4130466ad@nixpkgs.nixlore.dev>
In-Reply-To: <257784@nixpkgs.nixlore.dev>
References: <257784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257784/commits/49c4130466ad7e6ee9439282c6e9628646308cdc
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemminx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index fe078ba84acf..11fe3f070bba 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -56,7 +56,8 @@ maven.buildMavenPackage rec {
     !XMLSchemaDiagnosticsTest,
     !MissingChildElementCodeActionTest,
     !XSDValidationExternalResourcesTest,
-    !DocumentLifecycleParticipantTest"
+    !DocumentLifecycleParticipantTest,
+    !DTDValidationExternalResourcesTest"
   ];
 
   installPhase = ''
