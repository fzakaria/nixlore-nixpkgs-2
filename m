From: "Dave Gallant" <davegallant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3629
Date: Fri, 12 Feb 2021 14:57:52 +0000
Message-ID: <112909.patch.2c9b606792bd@nixpkgs.nixlore.dev>
In-Reply-To: <112909@nixpkgs.nixlore.dev>
References: <112909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112909/commits/2c9b606792bd3eaa631b03c9dbbee64218b6cef3
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode-extensions/ms-vsliveshare-vsliveshare/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/ms-vsliveshare-vsliveshare/default.nix b/pkgs/misc/vscode-extensions/ms-vsliveshare-vsliveshare/default.nix
index c49f798899fe..1bc7934e8f64 100644
--- a/pkgs/misc/vscode-extensions/ms-vsliveshare-vsliveshare/default.nix
+++ b/pkgs/misc/vscode-extensions/ms-vsliveshare-vsliveshare/default.nix
@@ -37,8 +37,8 @@ in ((vscode-utils.override { stdenv = gccStdenv; }).buildVscodeMarketplaceExtens
   mktplcRef = {
     name = "vsliveshare";
     publisher = "ms-vsliveshare";
-    version = "1.0.2902";
-    sha256 = "0fx2vi0wxamcwqcgcx7wpg8hi7f1c2pibrmd2qy2whilpsv3gzmb";
+    version = "1.0.3629";
+    sha256 = "sha256-fwdD3gXI6VRIOLNvqadE1dVOjFxDOtfTKN6Ox1VAe9M=";
   };
 }).overrideAttrs(attrs: {
   buildInputs = attrs.buildInputs ++ libs ++ [ autoPatchelfHook bash file makeWrapper ];
