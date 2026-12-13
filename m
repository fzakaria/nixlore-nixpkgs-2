From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/83] getsploit: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:40 +0000
Message-ID: <601939.patch.e9881f72947b@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/e9881f72947bbcf9d79520f99e33fdd4fd1da798
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ibc5a87626e315f3019735afb91dbe6c16a6a6964
---
 pkgs/by-name/ge/getsploit/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ge/getsploit/package.nix b/pkgs/by-name/ge/getsploit/package.nix
index 3a313b42c0bb..28cb7b5cb19c 100644
--- a/pkgs/by-name/ge/getsploit/package.nix
+++ b/pkgs/by-name/ge/getsploit/package.nix
@@ -36,8 +36,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     vulners
   ];
 
-  doInstallCheck = true;
-
   pythonImportsCheck = [ "getsploit" ];
 
   passthru.updateScript = nix-update-script { };
