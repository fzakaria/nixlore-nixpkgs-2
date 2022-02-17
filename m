From: "Wilson E. Husin" <wilson@husin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ko: 0.9.3 -> 0.10
Date: Thu, 17 Feb 2022 19:18:43 +0000
Message-ID: <160493.patch.ad7ab733597a@nixpkgs.nixlore.dev>
In-Reply-To: <160493@nixpkgs.nixlore.dev>
References: <160493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160493/commits/ad7ab733597a3c55c1d267e3aa33685a4e0db9e1
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ko/default.nix b/pkgs/development/tools/ko/default.nix
index ab206a090bb1..a7562429db59 100644
--- a/pkgs/development/tools/ko/default.nix
+++ b/pkgs/development/tools/ko/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "ko";
-  version = "0.9.3";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-cIrlhhk5Lt0Qt7q7rKw8EXrJqZWZEjrEUyHOvHiT6bs=";
+    sha256 = "sha256-Xhe5WNHQ+Oa1m/6VwC3zCwWzXRc1spSfPp4jySsOcuU=";
   };
   vendorSha256 = null;
 
