From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] varscan: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:05:58 +0000
Message-ID: <601769.patch.8e654075f3ad@nixpkgs.nixlore.dev>
In-Reply-To: <601769@nixpkgs.nixlore.dev>
References: <601769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601769/commits/8e654075f3ad5dafd71e91d02f669d6a47383fba
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/varscan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/va/varscan/package.nix b/pkgs/by-name/va/varscan/package.nix
index d748f75bfaad..620ff0a4aa7f 100644
--- a/pkgs/by-name/va/varscan/package.nix
+++ b/pkgs/by-name/va/varscan/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ jre ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
   dontUnpack = true;
 
