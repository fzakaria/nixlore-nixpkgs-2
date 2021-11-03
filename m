From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.18.925 -> 0.19.124
Date: Wed, 03 Nov 2021 05:48:18 +0000
Message-ID: <144351.patch.785ff9ab8031@nixpkgs.nixlore.dev>
In-Reply-To: <144351@nixpkgs.nixlore.dev>
References: <144351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144351/commits/785ff9ab80318a218b9245471b85075325d387f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index ffbeab36ff4f..3706269ebb7a 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jackett";
-  version = "0.18.925";
+  version = "0.19.124";
 
   src = fetchurl {
     url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.Mono.tar.gz";
-    sha256 = "1md0iy6sx0agsnvrj9m7bq1lvp5z34x7zv3pvwy4zw8b46w97mnz";
+    sha256 = "sha256-zU9gLmIwVrBs6LlP7WBjKpFba4vo2sOQVzlK68tx2LE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
