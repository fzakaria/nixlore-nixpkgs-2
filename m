From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nifi: 1.23.0 -> 1.23.2
Date: Fri, 01 Sep 2023 22:12:51 +0000
Message-ID: <252853.patch.7fdc7dc59382@nixpkgs.nixlore.dev>
In-Reply-To: <252853@nixpkgs.nixlore.dev>
References: <252853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252853/commits/7fdc7dc59382bc0749b791bc6e920c95537c3278
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-40037
https://nifi.apache.org/security.html#CVE-2023-40037

Release notes:
https://cwiki.apache.org/confluence/display/NIFI/Release+Notes#ReleaseNotes-Version1.23.2

(cherry picked from commit d13a7e781c410d8bfd71dbeb130815ab2c65a4f5)
---
 pkgs/servers/web-apps/nifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/nifi/default.nix b/pkgs/servers/web-apps/nifi/default.nix
index 49403b24f8947..cbbfbd08091a6 100644
--- a/pkgs/servers/web-apps/nifi/default.nix
+++ b/pkgs/servers/web-apps/nifi/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "nifi";
-  version = "1.23.0";
+  version = "1.23.2";
 
   src = fetchzip {
     url = "mirror://apache/nifi/${version}/nifi-${version}-bin.zip";
-    hash = "sha256-IWmekIrWGvVTOX2MG+3EkX4phWzdrhxH5vNWpsrsrvM=";
+    hash = "sha256-NRX0lEE5/HsYnZXtLDlPUpgWMsg/2Z3cRUnJwKDGxfw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
