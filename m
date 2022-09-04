From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] merge flavours build expr from nixos-unstable
Date: Sun, 04 Sep 2022 21:43:14 +0000
Message-ID: <189775.patch.071b9e29d8d2@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/071b9e29d8d2bb10a9be060e7056a0e5b02325bd
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flavours/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/flavours/default.nix b/pkgs/applications/misc/flavours/default.nix
index 5eafa0390771..2b864a384a99 100644
--- a/pkgs/applications/misc/flavours/default.nix
+++ b/pkgs/applications/misc/flavours/default.nix
@@ -5,15 +5,15 @@ rustPlatform.buildRustPackage rec {
   version = "0.5.2";
 
   src = fetchFromGitHub {
-    owner = "Misterio77";
+    owner = "Softsun2";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-P7F7PHP2EiZz6RgKbmqXRQOGG1P8TJ1emR0BEY9yBqk=";
+    rev = "54a4538b1942535759d7670af338e63374d183df";
+    sha256 = "1z9k0f196l1p6mp32cqgi6b3lagnc55n7bl52nax9lbrhr4vhvcd";
   };
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
-  cargoSha256 = "sha256-QlCjAtQGITGrWNKQM39QPmv/MPZaaHfwdHjal2i1qv4=";
+  cargoSha256 = "sha256-XiVIr2x7+mrkx5r95rQvBLyJL0uyqBGrNNTVuIIrSwY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -26,8 +26,8 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "An easy to use base16 scheme manager/builder that integrates with any workflow";
-    homepage = "https://github.com/Misterio77/flavours";
-    changelog = "https://github.com/Misterio77/flavours/releases/tag/v${version}";
+    homepage = "https://github.com/Softsun2/flavours";
+    changelog = "https://github.com/Softsun2/flavours/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fortuneteller2k ];
   };
