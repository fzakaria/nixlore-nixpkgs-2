From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v8_8_x: 8.8.278.14 -> 8.8.278.17
Date: Wed, 19 Oct 2022 14:37:20 +0000
Message-ID: <196770.patch.7db86a30ec7e@nixpkgs.nixlore.dev>
In-Reply-To: <196770@nixpkgs.nixlore.dev>
References: <196770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196770/commits/7db86a30ec7e16e00a9630b812611aef74270501
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/8_x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/v8/8_x.nix b/pkgs/development/libraries/v8/8_x.nix
index b5184bafcbff..d602082cb6f1 100644
--- a/pkgs/development/libraries/v8/8_x.nix
+++ b/pkgs/development/libraries/v8/8_x.nix
@@ -7,11 +7,11 @@
 # Use update.sh to update all checksums.
 
 let
-  version = "8.8.278.14";
+  version = "8.8.278.17";
   v8Src = fetchgit {
     url = "https://chromium.googlesource.com/v8/v8";
     rev = version;
-    sha256 = "0w6zldyas9w6p394876ssn3pnr5rjzjy1a5dcsmdkfj51m4rlg8m";
+    sha256 = "191b936c36vcnzcjxq9zr37g9jgpj0qfbr0yv9zscsbn656b2zxr";
   };
 
   git_url = "https://chromium.googlesource.com";
