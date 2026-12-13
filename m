From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/83] python3Packages.ffmpeg-normalize: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:52 +0000
Message-ID: <601939.patch.4dad48b3a381@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/4dad48b3a3817452cf3a5b7e6cf19e02658560e4
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ib03caf67102322cbdb7bf8fa0ad99a8e6a6a6964
---
 pkgs/development/python-modules/ffmpeg-normalize/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/ffmpeg-normalize/default.nix b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
index ee9bbd1289fe..0805c135ba2f 100644
--- a/pkgs/development/python-modules/ffmpeg-normalize/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
@@ -51,7 +51,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ffmpeg_normalize" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   meta = {
     description = "Normalize audio via ffmpeg";
