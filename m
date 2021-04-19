From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pacemaker: fix non-linux evaluation
Date: Mon, 19 Apr 2021 21:24:57 +0000
Message-ID: <119904.patch.d71b0e895521@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904/commits/d71b0e895521b90d2ef6707a55b25ae8c60e9dd4
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/logging/pacemaker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/logging/pacemaker/default.nix b/pkgs/misc/logging/pacemaker/default.nix
index d807ec42fad6..388d04f67429 100644
--- a/pkgs/misc/logging/pacemaker/default.nix
+++ b/pkgs/misc/logging/pacemaker/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     glib
     gnutls
     libqb
-    libuuid.dev
+    libuuid
     libxml2.dev
     libxslt.dev
     pam
