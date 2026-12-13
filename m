From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/83] mavproxy: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:54 +0000
Message-ID: <601939.patch.b858e5001edf@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/b858e5001edf10ff3c66a2d5a82292957a60605d
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ifceba90cf978c4e82d81a378b611b8886a6a6964
---
 pkgs/by-name/ma/mavproxy/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ma/mavproxy/package.nix b/pkgs/by-name/ma/mavproxy/package.nix
index a0bbdaaa40d6..b9512f822498 100644
--- a/pkgs/by-name/ma/mavproxy/package.nix
+++ b/pkgs/by-name/ma/mavproxy/package.nix
@@ -52,8 +52,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # No tests, but we can check the version
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  doInstallCheck = false;
-
   meta = {
     description = "MAVLink proxy and command line ground station";
     homepage = "https://github.com/ArduPilot/MAVProxy";
