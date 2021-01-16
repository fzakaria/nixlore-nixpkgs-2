From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.msjsdiag.debugger-for-chrome: Init at 4.12.11
Date: Sat, 16 Jan 2021 14:08:02 +0000
Message-ID: <109531.patch.0cc38806cc66@nixpkgs.nixlore.dev>
In-Reply-To: <109531@nixpkgs.nixlore.dev>
References: <109531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109531/commits/0cc38806cc66220a614f9309dd2626a22b6f838e
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 879a152a62b0..a6ada4415329 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -388,7 +388,7 @@ let
       ms-python.python = callPackage ./python {
         extractNuGet = callPackage ./python/extract-nuget.nix { };
       };
-      
+
       msjsdiag.debugger-for-chrome = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "debugger-for-chrome";
