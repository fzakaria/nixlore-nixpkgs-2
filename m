From: "ngerstle" <ngerstle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keycloak-metrics-spi: 2.5.3 -> 3.0.0
Date: Mon, 15 May 2023 15:24:05 +0000
Message-ID: <232058.patch.f9fdee869f1f@nixpkgs.nixlore.dev>
In-Reply-To: <232058@nixpkgs.nixlore.dev>
References: <232058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232058/commits/f9fdee869f1fdc8bbe7f4e5e3bdcc4eff0ee4c72
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version increase: compatible with keycloak 21

changelog:
    feat: adds support for Keycloak 21 (thanks @ghenadiibatalski )
    fix: realm names are now shown again instead of ids (thanks @diversit )
    other fixes and improvements (thanks @claudiunicolaa , @douph1 , @uberspot)
(cherry picked from commit e6d4b3b10191a42e5dd5ad51079a9d7e45c72a00)
---
 pkgs/servers/keycloak/keycloak-metrics-spi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix b/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
index b388e20aa1b1..e8d917fea3bd 100644
--- a/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
+++ b/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "keycloak-metrics-spi";
-  version = "2.5.3";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "https://github.com/aerogear/keycloak-metrics-spi/releases/download/${version}/keycloak-metrics-spi-${version}.jar";
-    sha256 = "15lsy8wjw6nlfdfhllc45z9l5474p0lsghrwzzsssvd68bw54gwv";
+    sha256 = "1r06xjnvd7wxl64jqpms6jnl4csfwigb9n9lxcjpkgh2jzfs43sp";
   };
 
   dontUnpack = true;
