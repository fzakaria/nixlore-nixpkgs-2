From: "Dominic Rubas" <rubas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabai: 3.3.4 -> 3.3.6
Date: Sat, 09 Jan 2021 14:47:25 +0000
Message-ID: <108861.patch.dcb5ce6317c3@nixpkgs.nixlore.dev>
In-Reply-To: <108861@nixpkgs.nixlore.dev>
References: <108861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108861/commits/dcb5ce6317c3447141c0b0e3cfca9c3fab024259
X-GitHub-Login: rubas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update is needed for MacOS 11.1

https://github.com/koekeishiya/yabai/blob/master/CHANGELOG.md
---
 pkgs/os-specific/darwin/yabai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index d4471da4781f..50967a0d4e25 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yabai";
-  version = "3.3.4";
+  version = "3.3.6";
 
   src = fetchFromGitHub {
     owner = "koekeishiya";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1pvyjdxgy7yxxz4x87f8an0dlxvxbnmv5kya8hkzw2na453ihvab";
+    sha256 = "0319k35c2rm0hsf0s5qdx4510g2n3nzg42cw1mhxcqrpi63604gg";
   };
 
   buildInputs = [ Carbon Cocoa ScriptingBridge xxd ];
