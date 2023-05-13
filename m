From: "Nicholas Sielicki" <git@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mutagen-compose: 0.16.5 -> 0.17.1 (CVE)
Date: Sat, 13 May 2023 03:45:50 +0000
Message-ID: <231592.patch.d4461bc51d19@nixpkgs.nixlore.dev>
In-Reply-To: <231592@nixpkgs.nixlore.dev>
References: <231592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231592/commits/d4461bc51d190310a6b83aa3c823139b5bdc8dfc
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This release includes the following changes from v0.17.0-1:
>
>    Updated to Mutagen v0.17.1
>        Fixes CVE-2023-30844
>        Fixes GHSA-fwj4-72fm-c93g
>    Updated to Go 1.20.4

https://github.com/mutagen-io/mutagen-compose/compare/v0.16.5...v0.17.1
---
 pkgs/tools/misc/mutagen-compose/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/mutagen-compose/default.nix b/pkgs/tools/misc/mutagen-compose/default.nix
index 1cd914bec657..2eaf83102a5b 100644
--- a/pkgs/tools/misc/mutagen-compose/default.nix
+++ b/pkgs/tools/misc/mutagen-compose/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "mutagen-compose";
-  version = "0.16.5";
+  version = "0.17.1";
 
   src = fetchFromGitHub {
     owner = "mutagen-io";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Rn3aXwez/WUGpuRvA6lkuECchpYek8KDMh6xzZOV9v0=";
+    sha256 = "sha256-B1UpN9lNMmWe4FtKos2RAGb0ef3xODeGrjD2MwkAYAI=";
   };
 
-  vendorHash = "sha256-EkLeB2zUJkKCWsJxMiYHSDgr0/8X24MT0Jp0nuYebds=";
+  vendorHash = "sha256-uILyJV6Lc4zZeqSl9JMlcUYAs0jDblsIPQKwgg2WOX8=";
 
   doCheck = false;
 
