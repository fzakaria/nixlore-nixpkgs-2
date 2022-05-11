From: "libjared" <libjared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dictd: remove deprecated `enable-dictorg` flag
Date: Wed, 11 May 2022 01:20:39 +0000
Message-ID: <172430.patch.104a92fe7722@nixpkgs.nixlore.dev>
In-Reply-To: <172430@nixpkgs.nixlore.dev>
References: <172430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172430/commits/104a92fe7722ae5f7b908e89f880afcf35988262
X-GitHub-Login: hypevhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag was removed in 1.13.0 and is now unrecognized
---
 pkgs/servers/dict/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/dict/default.nix b/pkgs/servers/dict/default.nix
index b35201ce1dfd..1b3962907781 100644
--- a/pkgs/servers/dict/default.nix
+++ b/pkgs/servers/dict/default.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation rec {
   patchPhase = "patch -p0 < ${./buildfix.diff}";
 
   configureFlags = [
-    "--enable-dictorg"
     "--datadir=/run/current-system/sw/share/dictd"
     "--sysconfdir=/etc"
   ];
