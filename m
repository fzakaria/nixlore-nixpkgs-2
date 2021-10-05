From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/misc/vscode-extensions/python/default.nix
Date: Tue, 05 Oct 2021 05:45:30 +0000
Message-ID: <140564.patch.1ed093d9c0cc@nixpkgs.nixlore.dev>
In-Reply-To: <140564@nixpkgs.nixlore.dev>
References: <140564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140564/commits/1ed093d9c0cc62fc7f6e36c187a16c8837888620
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/python/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index 6cbfa8d9e294..4a03c46dce4a 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -94,7 +94,6 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
     substituteInPlace "./package.json" \
       --replace "\"default\": \"ctags\"" "\"default\": \"${ctagsDefaultsTo}\""
 
-
     # Similar cleanup to what's done in the `debugpy` python package.
     # This prevent our autopatchelf logic to bark on unsupported binaries (`attach_x86.so`
     # was problematic) but also should make our derivation less heavy.
