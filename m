From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vsce/remote-ssh: 0.66.1 -> 0.76.1
Date: Sat, 12 Mar 2022 09:00:51 +0000
Message-ID: <163797.patch.3a26b25a2dac@nixpkgs.nixlore.dev>
In-Reply-To: <163797@nixpkgs.nixlore.dev>
References: <163797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163797/commits/3a26b25a2dac4d091a64c76ec6b92f54b651cccb
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/remote-ssh/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
index c87142321d69..b635614948ba 100644
--- a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
@@ -73,8 +73,8 @@ buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "remote-ssh";
     publisher = "ms-vscode-remote";
-    version = "0.66.1";
-    sha256 = "sha256-+v4UnGRG5xOc8k0IzvHUBHa128fhgd3jcmEuciiMQmI=";
+    version = "0.76.1";
+    sha256 = "sha256-iLgGkf9hx75whXI+kmkmiGw3fnkEGp37Ae7GMdAz0+Y=";
   };
 
   postPatch = ''
@@ -85,6 +85,6 @@ buildVscodeMarketplaceExtension {
   meta = with lib; {
     description = "Use any remote machine with a SSH server as your development environment.";
     license = licenses.unfree;
-    maintainers = with maintainers; [ SuperSandro2000 tbenst ];
+    maintainers = with maintainers; [ SuperSandro2000 tbenst Enzime ];
   };
 }
