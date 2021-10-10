From: "flexagoon" <flexagoon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.18.582 -> 0.18.925
Date: Sun, 10 Oct 2021 18:38:28 +0000
Message-ID: <141202.patch.34f77f423c0d@nixpkgs.nixlore.dev>
In-Reply-To: <141202@nixpkgs.nixlore.dev>
References: <141202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141202/commits/34f77f423c0d86a5b0928f1fc5f7550374fffedf
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 4814f956411d..ffbeab36ff4f 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jackett";
-  version = "0.18.582";
+  version = "0.18.925";
 
   src = fetchurl {
     url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.Mono.tar.gz";
-    sha256 = "sha256-WwTeUvBD790CP+mph2xKm/m7csYQgmXgJa4TLn5nsVI=";
+    sha256 = "1md0iy6sx0agsnvrj9m7bq1lvp5z34x7zv3pvwy4zw8b46w97mnz";
   };
 
   nativeBuildInputs = [ makeWrapper ];
