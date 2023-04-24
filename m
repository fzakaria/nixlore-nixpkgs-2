From: "BKSalman" <salman.f.abuhaimed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insomnia: fix libstdc++.so.6
Date: Mon, 24 Apr 2023 01:23:23 +0000
Message-ID: <227905.patch.b7291d04a2ba@nixpkgs.nixlore.dev>
In-Reply-To: <227905@nixpkgs.nixlore.dev>
References: <227905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227905/commits/b7291d04a2baab98592b738285ae2245dc96381b
X-GitHub-Login: BKSalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/insomnia/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
index ada97c3efbc6..ddede318e8a5 100644
--- a/pkgs/development/web/insomnia/default.nix
+++ b/pkgs/development/web/insomnia/default.nix
@@ -12,6 +12,7 @@ let
     libudev0-shim
     nghttp2
     openssl
+    stdenv.cc.cc.lib
   ];
 in stdenv.mkDerivation rec {
   pname = "insomnia";
