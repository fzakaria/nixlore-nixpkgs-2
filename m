From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/83] sapling: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:06 +0000
Message-ID: <601939.patch.47fbc4da32f8@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/47fbc4da32f861f835707c2678578a9c8ccad184
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I7288fd13be5a74a80915014a5c5271246a6a6964
---
 pkgs/by-name/sa/sapling/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
index 9c698f495815..d51f42441ad9 100644
--- a/pkgs/by-name/sa/sapling/package.nix
+++ b/pkgs/by-name/sa/sapling/package.nix
@@ -180,7 +180,6 @@ python312Packages.buildPythonApplication {
     versionCheckHook
   ];
   versionCheckProgramArg = "version";
-  doInstallCheck = true;
 
   passthru = {
     # Expose isl to nix repl as sapling.isl.
