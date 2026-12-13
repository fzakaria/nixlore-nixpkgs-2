From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/83] offpunk: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:00 +0000
Message-ID: <601939.patch.c0e8e3baee1b@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/c0e8e3baee1b3eb2e47457cea4fb0880b20fbb7a
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I4cf1e172d3708c0812e1ba929b10b0c56a6a6964
---
 pkgs/by-name/of/offpunk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index c35ee205ffc5..7368564fcaef 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -65,7 +65,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installManPage man/*.1
   '';
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
