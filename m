From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] fcitx5-hangul: 5.0.11 -> 5.1.0
Date: Fri, 18 Aug 2023 09:33:20 +0000
Message-ID: <249922.patch.56a34582a765@nixpkgs.nixlore.dev>
In-Reply-To: <249922@nixpkgs.nixlore.dev>
References: <249922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249922/commits/56a34582a76576347203ff1d5cd6067672c54aa4
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fcitx/fcitx5-hangul/compare/5.0.11...5.1.0
---
 pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix
index 18facb5fb31a..84d9c398cdda 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-hangul";
-  version = "5.0.11";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = pname;
     rev = version;
-    sha256 = "sha256-VA9LDGMJRJDDCxIsx7wpDgdc2V9cuWlydAq5yiIvpxA=";
+    sha256 = "sha256-3cJLF80oAqGSJvPPyKcHxaWysA9RtWYGgptailYd4dk=";
   };
 
   nativeBuildInputs = [
