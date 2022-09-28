From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] millet: 0.3.10 -> 0.3.11
Date: Wed, 28 Sep 2022 21:03:03 +0000
Message-ID: <193396.patch.05b817bade5f@nixpkgs.nixlore.dev>
In-Reply-To: <193396@nixpkgs.nixlore.dev>
References: <193396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193396/commits/05b817bade5f541d364ccc75f872c0e01da6318f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/millet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/millet/default.nix b/pkgs/development/tools/millet/default.nix
index 91fbbfdb81d4..abd786167a44 100644
--- a/pkgs/development/tools/millet/default.nix
+++ b/pkgs/development/tools/millet/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "millet";
-  version = "0.3.10";
+  version = "0.3.11";
 
   src = fetchFromGitHub {
     owner = "azdavis";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-7dTEir6U1FzI87XkxMXLX8HSVYiB95o25Bz993Eb8Jo=";
+    sha256 = "sha256-6xuqzeYTbBirkleyrza4y1i2m4sWhTHizq5BtAtoIHo=";
   };
 
-  cargoSha256 = "sha256-sHdAZBUk+PgF3i2dvKSbt5z0S/7W1nKbSIQXtPB5ino=";
+  cargoSha256 = "sha256-DZCeEd/bg8/IlJ/3XgPc28tI8w8j/nH99Bj3HffuqtU=";
 
   postPatch = ''
     rm .cargo/config.toml
