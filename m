From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/83] azure-cli: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:48 +0000
Message-ID: <601939.patch.d531b6959d9d@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/d531b6959d9dad6981711212b97f9218b4dfe59b
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I9bba3562e9bb9e7562f94b73b44c4b376a6a6964
---
 pkgs/by-name/az/azure-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index afb1c2ac88ce..0a7762ce9f24 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -322,7 +322,6 @@ py.pkgs.toPythonApplication (
       --set PYTHONPATH "${python3.pkgs.makePythonPath propagatedBuildInputs}:$out/${python3.sitePackages}"
     '';
 
-    doInstallCheck = true;
     installCheckPhase = ''
       export HOME=$TMPDIR
 
