From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/83] gamma-launcher: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:43 +0000
Message-ID: <601939.patch.d13f3b44b504@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/d13f3b44b50422ab249f94ba395475780c8a937a
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Id0318d4647b531512c1a256bb3268cb56a6a6964
---
 pkgs/by-name/ga/gamma-launcher/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
index 8ada97e34ca9..e6ec0423c327 100644
--- a/pkgs/by-name/ga/gamma-launcher/package.nix
+++ b/pkgs/by-name/ga/gamma-launcher/package.nix
@@ -46,7 +46,6 @@ python3Packages.buildPythonApplication rec {
     writableTmpDirAsHomeHook
   ];
   versionCheckKeepEnvironment = [ "HOME" ];
-  doInstallCheck = true;
 
   postFixup = ''
     wrapProgram $out/bin/gamma-launcher \
