From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immudb: 1.3.2 -> 1.4.0
Date: Thu, 13 Oct 2022 11:57:35 +0000
Message-ID: <195798.patch.514f584cfc8b@nixpkgs.nixlore.dev>
In-Reply-To: <195798@nixpkgs.nixlore.dev>
References: <195798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195798/commits/514f584cfc8b881178a7c699cfabab07f6a97556
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/immudb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/immudb/default.nix b/pkgs/servers/nosql/immudb/default.nix
index a2f56f4f45c9..e5269ec0cb63 100644
--- a/pkgs/servers/nosql/immudb/default.nix
+++ b/pkgs/servers/nosql/immudb/default.nix
@@ -14,13 +14,13 @@ let
 in
 buildGoModule rec {
   pname = "immudb";
-  version = "1.3.2";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "codenotary";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-lcKjeqZeTQQMhVjnWNP3c+HanI/eenfUbpZJAo5FEkM=";
+    sha256 = "sha256-L8RvbMmq9DPJ2FvxlCE1KC8TRhmZA5CrzUPmr9JNy0Q=";
   };
 
   preBuild = ''
@@ -31,7 +31,7 @@ buildGoModule rec {
 
   proxyVendor = true; # check if this is needed anymore when updating
 
-  vendorSha256 = "sha256-gMpkV0XqY6wh7s0lndIdCoYlvVBrMk7/lvyDVqnJ66c=";
+  vendorSha256 = "sha256-+k2oH3qs9rLLh1rfxfTCAv3UyWnmaX6pVhYXV20F0lY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
