From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package] github-desktop
Date: Sun, 18 Sep 2022 01:47:43 +0000
Message-ID: <191681.c1250172577@nixpkgs.nixlore.dev>
In-Reply-To: <191681@nixpkgs.nixlore.dev>
References: <191681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191681#issuecomment-1250172577
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
index a834a335706..0f9fa0bd2bf 100644
--- a/pkgs/applications/version-management/github-desktop/default.nix
+++ b/pkgs/applications/version-management/github-desktop/default.nix
@@ -15,6 +15,7 @@
 , cups
 , mesa
 , systemd
+, openssl_1_1
 }:
 
 stdenv.mkDerivation rec {
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     cups
     mesa
+    openssl_1_1
   ];
 
   unpackPhase = ''
```
