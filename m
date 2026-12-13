From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/83] dotmatch: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:41 +0000
Message-ID: <601939.patch.8cc5576c59e5@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/8cc5576c59e5b4dfea534ccbc99acc0a96969ce8
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I86ec9f6a2971737f28582f88ad6ed3806a6a6964
---
 pkgs/by-name/do/dotmatch/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/do/dotmatch/package.nix b/pkgs/by-name/do/dotmatch/package.nix
index 8c290a17a73e..69dc4c99ad83 100644
--- a/pkgs/by-name/do/dotmatch/package.nix
+++ b/pkgs/by-name/do/dotmatch/package.nix
@@ -31,7 +31,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "quickdna"
   ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   postInstallCheck = ''
     test "$($out/bin/dotmatch dist ACGT AGGT)" = 1
