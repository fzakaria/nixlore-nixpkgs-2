From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdbook: 0.4.21 -> 0.4.22
Date: Sun, 04 Dec 2022 09:07:57 +0000
Message-ID: <204423.patch.b113eb9c1326@nixpkgs.nixlore.dev>
In-Reply-To: <204423@nixpkgs.nixlore.dev>
References: <204423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204423/commits/b113eb9c1326ac305ba09b681293d62ffe2c09f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index 56d60eb7fb55..1249084d4cfa 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mdbook";
-  version = "0.4.21";
+  version = "0.4.22";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "mdBook";
     rev = "v${version}";
-    sha256 = "sha256-ggcyOsA4cyo5l87cZmOMI0w1gCzmWy9NRJiWxjBdB1E=";
+    sha256 = "sha256-/oCMqskEoHhXmJ0HZQwnPrt+LU8hfWbyo9sPy8F0zAk=";
   };
 
-  cargoSha256 = "sha256-KVoMC8ypikABVkIj5dCSHzYZ9CV8UMuAFxSEYLaQTSk=";
+  cargoSha256 = "sha256-ew6UsiXHbH4exwq+VxZiw/lJmiAzbdPtOMXTISKAd1U=";
 
   buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
 
