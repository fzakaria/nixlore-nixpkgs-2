From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mask: 0.11.1 -> 0.11.2
Date: Thu, 28 Jul 2022 03:56:44 +0000
Message-ID: <183192.patch.28f348cd3b79@nixpkgs.nixlore.dev>
In-Reply-To: <183192@nixpkgs.nixlore.dev>
References: <183192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183192/commits/28f348cd3b796a0bb3dbd7017d77907ec26e5cea
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mask/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/mask/default.nix b/pkgs/development/tools/mask/default.nix
index ed1b80787c4e..343d41be6f10 100644
--- a/pkgs/development/tools/mask/default.nix
+++ b/pkgs/development/tools/mask/default.nix
@@ -2,23 +2,23 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mask";
-  version = "0.11.1";
+  version = "0.11.2";
 
   src = fetchFromGitHub {
-    owner = "jakedeichert";
+    owner = "jacobdeichert";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-qRN9M/DxkxcF1/dmYqmf3qB8yHzuaN3LRENy1ehgg0c=";
+    sha256 = "sha256-mlARZ05xppPvr6Z5uoveYt3Y3LtdMkbFqxW1EkX+ud0=";
   };
 
-  cargoSha256 = "sha256-7ts63n9aGtaK8INBh11TShOQCVpV+82VADmNbKURv+g=";
+  cargoSha256 = "sha256-EulRz/IjLLvNT9YxyNjJynFEGyQ/Q2Out984xS9Wp5o=";
 
   # tests require mask to be installed
   doCheck = false;
 
   meta = with lib; {
     description = "A CLI task runner defined by a simple markdown file";
-    homepage = "https://github.com/jakedeichert/mask";
+    homepage = "https://github.com/jacobdeichert/mask";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
   };
