From: "Anton Arapov" <anton@deadbeef.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zncModules.push: 2016-10-12 -> 2022-08-24
Date: Wed, 18 Jan 2023 15:40:18 +0000
Message-ID: <211416.patch.984cfd8b0cfb@nixpkgs.nixlore.dev>
In-Reply-To: <211416@nixpkgs.nixlore.dev>
References: <211416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211416/commits/984cfd8b0cfbd1985516538eec5c9a37c51d8aea
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update znc push module to the latest greatest. it supports igloo now!

Signed-off-by: Anton Arapov <anton@deadbeef.mx>
---
 pkgs/applications/networking/znc/modules.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
index 1620c2878eea..a5a88cef1b66 100644
--- a/pkgs/applications/networking/znc/modules.nix
+++ b/pkgs/applications/networking/znc/modules.nix
@@ -181,14 +181,14 @@ in
 
   push = zncDerivation rec {
     pname = "znc-push";
-    version = "unstable-2016-10-12";
+    version = "unstable-2022-08-24";
     module_name = "push";
 
     src = fetchFromGitHub {
       owner = "jreese";
       repo = "znc-push";
-      rev = "cf08b9e0f483f03c28d72dd78df932cbef141f10";
-      sha256 = "0xpwjw8csyrg736g1jc1n8d6804x6kbdkrvldzhk9ldj4iwqz7ay";
+      rev = "23d84678de2696e0b1f51aa5074764d29a98d37b";
+      hash = "sha256-5/HU0sR8B32ctkdAwYWtjh60/0JUdCDzLAXYOo0dIaw=";
     };
 
     meta = {
