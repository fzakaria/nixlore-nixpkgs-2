From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-web: 1.8.5 -> 1.9.0
Date: Mon, 27 Sep 2021 17:01:10 +0000
Message-ID: <139647.patch.4484be0a520d@nixpkgs.nixlore.dev>
In-Reply-To: <139647@nixpkgs.nixlore.dev>
References: <139647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139647/commits/4484be0a520dccc0ecca7678c1e7473acf1f2108
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/element/element-web.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
index 05c5e732ced5..d1f128dda159 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web.nix
@@ -12,11 +12,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "element-web";
-  version = "1.8.5";
+  version = "1.9.0";
 
   src = fetchurl {
     url = "https://github.com/vector-im/element-web/releases/download/v${version}/element-v${version}.tar.gz";
-    sha256 = "sha256-E3H6iXBRi4mnhu0mu96ly9f8AYOiMFf9zTcpjDmfHy4=";
+    sha256 = "sha256-QMLa1Bgz9feAAR9PKVXAzlRDztJBZnGIG+SsPgwvYRw=";
   };
 
   installPhase = ''
