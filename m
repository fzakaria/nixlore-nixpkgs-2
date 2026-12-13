From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/83] mimeo: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:56 +0000
Message-ID: <601939.patch.e1937082970c@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/e1937082970c9976f5e1bf135d7eddcc40c24162
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I71375d2f36053876759c8977468885ad6a6a6964
---
 pkgs/by-name/mi/mimeo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/mimeo/package.nix b/pkgs/by-name/mi/mimeo/package.nix
index 4ac69cb3519a..6e1a3d552979 100644
--- a/pkgs/by-name/mi/mimeo/package.nix
+++ b/pkgs/by-name/mi/mimeo/package.nix
@@ -31,7 +31,6 @@ python3Packages.buildPythonApplication {
                      "EXE_FILE = '${file}/bin/file'"
   '';
 
-  doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/mimeo --help > /dev/null
   '';
