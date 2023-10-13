From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] quartus-prime-lite: move passthru towards end
Date: Fri, 13 Oct 2023 15:22:32 +0000
Message-ID: <260906.patch.5776af89e7d8@nixpkgs.nixlore.dev>
In-Reply-To: <260906@nixpkgs.nixlore.dev>
References: <260906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260906/commits/5776af89e7d89dc07118dbfb4ce8b9a8220646df
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coding style.

(cherry picked from commit 3338d3c50fe5cc314ac2622b7a36fbf2d702b509)
---
 pkgs/applications/editors/quartus-prime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index d2ffcd088fb8..84a587e9621a 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -56,8 +56,6 @@ in buildFHSEnv rec {
     libxcrypt-legacy
   ];
 
-  passthru = { inherit unwrapped; };
-
   extraInstallCommands = ''
     mkdir -p $out/share/applications $out/share/icons/128x128
     ln -s ${desktopItem}/share/applications/* $out/share/applications
@@ -99,4 +97,6 @@ in buildFHSEnv rec {
 
   # Run the wrappers directly, instead of going via bash.
   runScript = "";
+
+  passthru = { inherit unwrapped; };
 }
