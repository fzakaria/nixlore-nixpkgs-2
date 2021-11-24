From: "GOKOP" <igorbugajski@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] translate-shell: fixed indentation in default.nix
Date: Wed, 24 Nov 2021 13:50:45 +0000
Message-ID: <147259.patch.23ed0ced9158@nixpkgs.nixlore.dev>
In-Reply-To: <147259@nixpkgs.nixlore.dev>
References: <147259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147259/commits/23ed0ced91589d980ff9f39be095c015a4f79492
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 907ac61491a228a85d7669b9e6b518af9b370fdd)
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
 
