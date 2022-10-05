From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_dogdns:_unstable-2021-10-07_=E2=86=92_0.1.0?=
Date: Wed, 05 Oct 2022 09:15:10 +0000
Message-ID: <194564.patch.c6dfcab4c6af@nixpkgs.nixlore.dev>
In-Reply-To: <194564@nixpkgs.nixlore.dev>
References: <194564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194564/commits/c6dfcab4c6af7db465f03cdb442264d37a27cb17
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dogdns/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/dogdns/default.nix b/pkgs/tools/networking/dogdns/default.nix
index 0adca07798f2..47c3ca8a32ea 100644
--- a/pkgs/tools/networking/dogdns/default.nix
+++ b/pkgs/tools/networking/dogdns/default.nix
@@ -12,13 +12,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "dogdns";
-  version = "unstable-2021-10-07";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "ogham";
     repo = "dog";
-    rev = "721440b12ef01a812abe5dc6ced69af6e221fad5";
-    sha256 = "sha256-y3T0vXg7631FZ4bzcbQjz3Buui/DFxh9LG8BZWwynp0=";
+    rev = "v${version}";
+    sha256 = "sha256-/qefunr1mozOIPdVJlq39+x02C+ub4ftzhtsZjVYESE=";
   };
 
   nativeBuildInputs = [ installShellFiles just pandoc ]
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
     just man
   '';
 
-  cargoSha256 = "sha256-agepQVJbqbjzFbEBKbM7BNxc8FlklOrCsTgCAOcuptc=";
+  cargoSha256 = "sha256-KwP1Un1VNr3zKvwLAq+IXXNY6m2mNgqrp8j/AQZW/30=";
 
   postInstall = ''
     installShellCompletion completions/dog.{bash,fish,zsh}
