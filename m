From: "Dominik Ritter" <dritter03@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] enpass: Fix baseurl
Date: Tue, 22 Nov 2022 00:31:15 +0000
Message-ID: <202274.patch.0355bc86539c@nixpkgs.nixlore.dev>
In-Reply-To: <202274@nixpkgs.nixlore.dev>
References: <202274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202274/commits/0355bc86539c871567ed66df8b2a170aac6e85b3
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/enpass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
index e7a3eb8bae3c..0a6ec468e068 100644
--- a/pkgs/tools/security/enpass/default.nix
+++ b/pkgs/tools/security/enpass/default.nix
@@ -14,7 +14,7 @@ let
 
   data = all_data.${system_map.${stdenv.hostPlatform.system} or (throw "Unsupported platform")};
 
-  baseUrl = "http://repo.sinew.in";
+  baseUrl = "https://apt.enpass.io";
 
   # used of both wrappers and libpath
   libPath = lib.makeLibraryPath (with xorg; [
