From: "magnouvean" <c6af1d08-d039-472f-b890-6eaf2e96e961@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] ferdium: 6.0.0-nightly.40 -> 6.0.0-nightly.65
Date: Thu, 19 May 2022 07:58:08 +0000
Message-ID: <173582.patch.48a17e501e5c@nixpkgs.nixlore.dev>
In-Reply-To: <173582@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582/commits/48a17e501e5c53f77fbb93b89dcaff226437def1
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/ferdium/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 1b9db7505db5..5770b74a7537 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -17,10 +17,10 @@ in
 mkFranzDerivation' rec {
   pname = "ferdium";
   name = "Ferdium";
-  version = "6.0.0-nightly.40";
+  version = "6.0.0-nightly.65";
   src = fetchurl {
     url = "https://github.com/ferdium/ferdium-app/releases/download/v${version}/ferdium_${version}_amd64.deb";
-    sha256 = "sha256-pDVWVUQRJqFyaMGIhMekNzz8DVq+B8M3fD0JC8+7x2E=";
+    sha256 = "sha256-vmu74aLAKGbmRf9hkMUL5VOfi/Cbvdix9MzsZK1qW80=";
   };
 
   extraBuildInputs = [ xorg.libxshmfence ];
