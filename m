From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/83] usbsdmux: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:12 +0000
Message-ID: <601939.patch.8195409c46c5@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/8195409c46c54dd66e155698b4f5044a6a3659dc
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I096f6a3095b89b2795e79795144ee8816a6a6964
---
 pkgs/by-name/us/usbsdmux/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/us/usbsdmux/package.nix b/pkgs/by-name/us/usbsdmux/package.nix
index 861cf617909b..827bf73fc0c8 100644
--- a/pkgs/by-name/us/usbsdmux/package.nix
+++ b/pkgs/by-name/us/usbsdmux/package.nix
@@ -31,8 +31,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     udevCheckHook
   ];
 
-  doInstallCheck = true;
-
   postInstall = ''
     install -Dm0444 -t $out/lib/udev/rules.d/ contrib/udev/99-usbsdmux.rules
   '';
