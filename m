From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.18.459 -> 0.18.475
Date: Sun, 25 Jul 2021 23:22:36 +0000
Message-ID: <131528.patch.59fe96ed48a8@nixpkgs.nixlore.dev>
In-Reply-To: <131528@nixpkgs.nixlore.dev>
References: <131528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131528/commits/59fe96ed48a80dacefdc242086ea9dd01494e64c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index ccda9bcddb95..38a45d73ae9e 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jackett";
-  version = "0.18.459";
+  version = "0.18.475";
 
   src = fetchurl {
     url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.Mono.tar.gz";
-    sha256 = "sha256-KOdUMJ29bqJ7WyE4BxMDRsPdIKwZNRfrbIItdoeexUk=";
+    sha256 = "sha256-HsT9R7whXD11wiunzDO2/jNLXFUG9QjzY8aG5MwsIdw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
