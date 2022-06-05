From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wfdb: Remove maksteel as maintainer
Date: Sun, 05 Jun 2022 03:50:09 +0000
Message-ID: <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
In-Reply-To: <176334@nixpkgs.nixlore.dev>
References: <176334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176334/commits/ea894638b4a3c62f6c20335fb06c7bb1ab6081e6
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure he wants to maintain.
---
 pkgs/tools/misc/wfdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
index 4157a76d8ecc..7948ca10bb39 100644
--- a/pkgs/tools/misc/wfdb/default.nix
+++ b/pkgs/tools/misc/wfdb/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     homepage = "https://physionet.org/content/wfdb";
     # Library as LGPL2 and application as GPLv2 or later
     license = [ licenses.lgpl2 licenses.gpl2Plus ];
-    maintainers = [ maintainers.maksteel ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
