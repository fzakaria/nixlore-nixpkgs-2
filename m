From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/83] python3Packages.python-swiftclient: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:29 +0000
Message-ID: <601939.patch.b5a04078b4da@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/b5a04078b4da2371214a4a41f22f79a90a1fd970
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ie8e2bfa034cf945ff818b27b9e0c737e6a6a6964
---
 pkgs/development/python-modules/python-swiftclient/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
index f4948c8e01d2..5013aea08b97 100644
--- a/pkgs/development/python-modules/python-swiftclient/default.nix
+++ b/pkgs/development/python-modules/python-swiftclient/default.nix
@@ -65,7 +65,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   postInstall = ''
     installShellCompletion --cmd swift --bash tools/swift.bash_completion
