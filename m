From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/83] openwebrx: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:01 +0000
Message-ID: <601939.patch.10c527f4ba62@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/10c527f4ba62a838c91a4858d9660ca9d84789ed
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Id5cad2ebdb201152a57adca1d1a28fdd6a6a6964
---
 pkgs/by-name/op/openwebrx/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/openwebrx/package.nix b/pkgs/by-name/op/openwebrx/package.nix
index 6ceb2dcb78e1..ad952593a58e 100644
--- a/pkgs/by-name/op/openwebrx/package.nix
+++ b/pkgs/by-name/op/openwebrx/package.nix
@@ -123,7 +123,6 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   passthru = {
     inherit js8py owrx_connector;
