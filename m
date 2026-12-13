From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/83] badkeys: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:33 +0000
Message-ID: <601939.patch.8ea7120d9437@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/8ea7120d943716f4aa74aff1339b8f9e8fc4d3e5
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I45ef8498e25d8bc2b7a189a89bd936296a6a6964
---
 pkgs/by-name/ba/badkeys/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
index 3207f253c54d..1ffad6ce82e2 100644
--- a/pkgs/by-name/ba/badkeys/package.nix
+++ b/pkgs/by-name/ba/badkeys/package.nix
@@ -47,7 +47,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   meta = {
     description = "Tool to find common vulnerabilities in cryptographic public keys";
