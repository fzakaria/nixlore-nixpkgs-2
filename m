From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/83] python3Packages.mike: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:22 +0000
Message-ID: <601939.patch.947a7f4c3190@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/947a7f4c319014fbc7a965cabcbe7c1dbc392d21
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I6d0537771ec02cd04fbae8c78cd8bd106a6a6964
---
 pkgs/development/python-modules/mike/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mike/default.nix b/pkgs/development/python-modules/mike/default.nix
index 4cd526cd0543..5957642ba5f7 100644
--- a/pkgs/development/python-modules/mike/default.nix
+++ b/pkgs/development/python-modules/mike/default.nix
@@ -55,7 +55,6 @@ buildPythonPackage rec {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   __darwinAllowLocalNetworking = true;
 
