From: "GOKOP" <igorbugajski@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] translate-shell: fixed indentation in default.nix
Date: Tue, 16 Nov 2021 23:13:44 +0000
Message-ID: <146322.patch.907ac61491a2@nixpkgs.nixlore.dev>
In-Reply-To: <146322@nixpkgs.nixlore.dev>
References: <146322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146322/commits/907ac61491a228a85d7669b9e6b518af9b370fdd
X-GitHub-Login: GOKOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/translate-shell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/translate-shell/default.nix b/pkgs/applications/misc/translate-shell/default.nix
index 957ab3de0b80..be2ee1e7a851 100644
--- a/pkgs/applications/misc/translate-shell/default.nix
+++ b/pkgs/applications/misc/translate-shell/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
         rlwrap
         groff
         fribidi
-		hexdump
+        hexdump
       ]}
   '';
 
