From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/83] python3Packages.seccomp: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:37 +0000
Message-ID: <601939.patch.44e1e20af841@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/44e1e20af8415d26a0aca2f869354de5b730112d
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I51254b76c8f8c971c46128c74f56eb8e6a6a6964
---
 pkgs/development/python-modules/seccomp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/seccomp/default.nix b/pkgs/development/python-modules/seccomp/default.nix
index bc416f762a3a..128fc948b905 100644
--- a/pkgs/development/python-modules/seccomp/default.nix
+++ b/pkgs/development/python-modules/seccomp/default.nix
@@ -17,7 +17,6 @@ buildPythonPackage rec {
   buildInputs = [ libseccomp ];
 
   unpackCmd = "tar xf $curSrc";
-  doInstallCheck = true;
 
   postPatch = ''
     substituteInPlace ./setup.py \
