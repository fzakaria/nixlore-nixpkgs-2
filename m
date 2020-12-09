From: "Tad Fisher" <129148+tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFirefoxAddon: fix typo
Date: Wed, 09 Dec 2020 19:59:03 +0000
Message-ID: <106481.patch.3a5aeb153921@nixpkgs.nixlore.dev>
In-Reply-To: <106481@nixpkgs.nixlore.dev>
References: <106481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106481/commits/3a5aeb153921db56d98e204b074c5a57cc039b38
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfirefoxaddon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
index 4b7c68484d2e..1f50876ce2d4 100644
--- a/pkgs/build-support/fetchfirefoxaddon/default.nix
+++ b/pkgs/build-support/fetchfirefoxaddon/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   inherit name;
   extid = "${src.outputHash}@${name}";
   passthru = {
-    exitd=extid;
+    inherit extid;
   };
 
   builder = writeScript "xpibuilder" ''
