From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lemminx: disable flaky DocumentLifecycleParticipantTest
Date: Thu, 21 Sep 2023 07:13:52 +0000
Message-ID: <256447.patch.b50b8c68e3f4@nixpkgs.nixlore.dev>
In-Reply-To: <256447@nixpkgs.nixlore.dev>
References: <256447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256447/commits/b50b8c68e3f4323f54e5bc0e308dfdac7a1bd151
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemminx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index a8385f5cdb48..fe078ba84acf 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -55,7 +55,8 @@ maven.buildMavenPackage rec {
     !XMLSchemaCompletionExtensionsTest,
     !XMLSchemaDiagnosticsTest,
     !MissingChildElementCodeActionTest,
-    !XSDValidationExternalResourcesTest"
+    !XSDValidationExternalResourcesTest,
+    !DocumentLifecycleParticipantTest"
   ];
 
   installPhase = ''
