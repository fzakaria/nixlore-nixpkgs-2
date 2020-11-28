From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fixup! try to fix 'oil: Invalid applet name 'bash'.'
Date: Sat, 28 Nov 2020 14:47:02 +0000
Message-ID: <105233.patch.d076858c47ec@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233/commits/d076858c47ec5072ee5c1b8021fd06fc7d393731
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fb1399ceb69..63a7180045fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8581,7 +8581,7 @@ in
     mkdir -p $out/bin
     cat <<PROG > $out/bin/bash
     #!${oil}/bin/osh
-    exec ${oil}/bin/osh "$@"
+    exec ${oil}/bin/osh "\$@"
     PROG
     chmod +x "$out/bin/bash"
     ln -s ${oil}/bin/osh $out/bin/sh
