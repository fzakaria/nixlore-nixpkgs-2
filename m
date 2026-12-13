From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/83] python3Packages.tlparse: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:38 +0000
Message-ID: <601939.patch.1e045f9c0df0@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/1e045f9c0df0aea9fc707a86549cb78a8f92fe21
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5e96ae05c20bf9bcf0ad5a546bd483a56a6a6964
---
 pkgs/development/python-modules/tlparse/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/tlparse/default.nix b/pkgs/development/python-modules/tlparse/default.nix
index 74ec70116a55..a2ce8cad7d1c 100644
--- a/pkgs/development/python-modules/tlparse/default.nix
+++ b/pkgs/development/python-modules/tlparse/default.nix
@@ -36,7 +36,6 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [ oniguruma ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   # Run `cargo check` as integration test
