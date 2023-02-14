From: "Matheus Vieira" <matheus.v4200@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartus-prime-lite: add missing libcrypt.so.1
Date: Tue, 14 Feb 2023 10:48:06 +0000
Message-ID: <216296.patch.f9abbb8722e7@nixpkgs.nixlore.dev>
In-Reply-To: <216296@nixpkgs.nixlore.dev>
References: <216296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216296/commits/f9abbb8722e73f871fbb537595dc2319fb70b975
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8065069c54c21c7cc8d6aed7726c5d5acf21b666)
---
 pkgs/applications/editors/quartus-prime/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index d8e57fdb508f..50eacf97bf85 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -44,6 +44,7 @@ in buildFHSUserEnv rec {
     xorg.libXext
     xorg.libXrender
     libudev0-shim
+    libxcrypt
   ];
 
   passthru = { inherit unwrapped; };
