From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/83] trash-cli: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:10 +0000
Message-ID: <601939.patch.5e96a2b8dcf9@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/5e96a2b8dcf94197748d72841eb16f1f18f645ad
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I664a6155ad46eb4f7c401fa4c9f86be26a6a6964
---
 pkgs/by-name/tr/trash-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tr/trash-cli/package.nix b/pkgs/by-name/tr/trash-cli/package.nix
index 44d49229a310..68b19f3f4820 100644
--- a/pkgs/by-name/tr/trash-cli/package.nix
+++ b/pkgs/by-name/tr/trash-cli/package.nix
@@ -42,7 +42,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     sed -i '/typing/d' setup.cfg
   '';
 
-  doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
 
