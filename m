From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/83] persistent-evdev: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:02 +0000
Message-ID: <601939.patch.051f8b13cd0b@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/051f8b13cd0b260cfc8b534b54315e9ea5682803
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I10c59a63815cfbc4616d192afe9651e36a6a6964
---
 pkgs/by-name/pe/persistent-evdev/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pe/persistent-evdev/package.nix b/pkgs/by-name/pe/persistent-evdev/package.nix
index 309a2f749980..0752d353e163 100644
--- a/pkgs/by-name/pe/persistent-evdev/package.nix
+++ b/pkgs/by-name/pe/persistent-evdev/package.nix
@@ -26,8 +26,6 @@ python3Packages.buildPythonPackage {
     udevCheckHook
   ];
 
-  doInstallCheck = true;
-
   postPatch = ''
     patchShebangs bin/persistent-evdev.py
   '';
