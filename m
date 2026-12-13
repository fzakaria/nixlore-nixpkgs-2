From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/83] python3Packages.plover-stroke: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:23 +0000
Message-ID: <601939.patch.a0c12dcb759a@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/a0c12dcb759a132ad302c02a49d47ad4796c2e20
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5650a0c787c6c5f6c1f481259a7ba13f6a6a6964
---
 pkgs/development/python-modules/plover-stroke/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix
index c440205c2f7d..160c284a1247 100644
--- a/pkgs/development/python-modules/plover-stroke/default.nix
+++ b/pkgs/development/python-modules/plover-stroke/default.nix
@@ -32,8 +32,6 @@ buildPythonPackage (finalAttrs: {
     pyside6
   ];
 
-  doInstallCheck = true;
-
   nativeInstallCheckInputs = [
     versionCheckHook
     which
