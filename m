From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/83] kubexhunt: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:42 +0000
Message-ID: <601939.patch.bc9ec1aed523@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/bc9ec1aed5235f78ba212681d53559f933023c8f
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I429b32e2b73e40ba63c3c9259ffcda436a6a6964
---
 pkgs/by-name/ku/kubexhunt/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubexhunt/package.nix b/pkgs/by-name/ku/kubexhunt/package.nix
index 32169ded49ad..3b1f91488ece 100644
--- a/pkgs/by-name/ku/kubexhunt/package.nix
+++ b/pkgs/by-name/ku/kubexhunt/package.nix
@@ -38,8 +38,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "kubexhunt" ];
 
-  doInstallCheck = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
