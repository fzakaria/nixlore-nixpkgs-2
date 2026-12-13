From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/83] python3Packages.ffmpeg-progress-yield: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:20 +0000
Message-ID: <601939.patch.22af18847915@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/22af188479155052ada1594ce97da4035523adf4
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Icc00c1909908122014b24a2d3fd3bb666a6a6964
---
 .../development/python-modules/ffmpeg-progress-yield/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
index 202bdb7a7370..1f7ff34a7f71 100644
--- a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
@@ -50,7 +50,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ffmpeg_progress_yield" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
 
   meta = {
     description = "Run an ffmpeg command with progress";
