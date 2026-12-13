From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabiql: 3.3.0 -> 3.4.0
Date: Sun, 13 Dec 2026 12:06:28 +0000
Message-ID: <601817.patch.b3501f84ed96@nixpkgs.nixlore.dev>
In-Reply-To: <601817@nixpkgs.nixlore.dev>
References: <601817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601817/commits/b3501f84ed96db36d15b1adcb9220f5778e33249
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabiql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sabiql/package.nix b/pkgs/by-name/sa/sabiql/package.nix
index 14c10b10fb4b..df8f6e36398f 100644
--- a/pkgs/by-name/sa/sabiql/package.nix
+++ b/pkgs/by-name/sa/sabiql/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sabiql";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "riii111";
     repo = "sabiql";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MlZhQHR9jhZTHj40lbf7b4xitVwv/M9LTLzX/3Kpy9Q=";
+    hash = "sha256-j+D7IhpqPEOTJybGsNj+YHUd6RW5wLPuIZHwcvWiHHk=";
   };
 
-  cargoHash = "sha256-D9iu8meW4Y9umEXS0Xe8kMS8tlGAOvkBnJzTeQMnxA0=";
+  cargoHash = "sha256-8+sQu1JesI5QMVStby5t4+Z9E/iXm96Yc6UOGENwzR4=";
 
   # Upstream use latest rust version need to patch use nixpkgs version
   postPatch = ''
