From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/83] snakefmt: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:08 +0000
Message-ID: <601939.patch.352a3a1429e0@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/352a3a1429e055e7a39864a8ced5df8c4713f5d8
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I2320add4e15d6c2ee64e122e8e1e4a076a6a6964
---
 pkgs/by-name/sn/snakefmt/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sn/snakefmt/package.nix b/pkgs/by-name/sn/snakefmt/package.nix
index 99b8152bcb2a..e205346aebe2 100644
--- a/pkgs/by-name/sn/snakefmt/package.nix
+++ b/pkgs/by-name/sn/snakefmt/package.nix
@@ -31,7 +31,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "snakefmt" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
