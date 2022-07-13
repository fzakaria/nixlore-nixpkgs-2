From: "Romanos Skiadas" <rom.skiad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: 0.9.0 -> 0.9.1
Date: Wed, 13 Jul 2022 19:54:12 +0000
Message-ID: <181391.patch.b76bd25aca54@nixpkgs.nixlore.dev>
In-Reply-To: <181391@nixpkgs.nixlore.dev>
References: <181391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181391/commits/b76bd25aca5458a9ecc674afb7fc122c5c66e8ee
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gopls/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/gopls/default.nix b/pkgs/development/tools/gopls/default.nix
index a80989488763..405cb6141d4d 100644
--- a/pkgs/development/tools/gopls/default.nix
+++ b/pkgs/development/tools/gopls/default.nix
@@ -2,17 +2,17 @@
 
 buildGoModule rec {
   pname = "gopls";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "tools";
     rev = "gopls/v${version}";
-    sha256 = "sha256-pEEqzaV3B/eDSiqJa5AZydlmYrvpD9CDryy2rHf4N5Y=";
+    sha256 = "sha256-+9NOQRu7cwEkRMB+HFEVrF7Z8y5UCxdUL005vZFPUHk=";
   };
 
   modRoot = "gopls";
-  vendorSha256 = "sha256-ZdFYAQxStbY6KPyRAHvnwPeKLrOLVrr59MMyjknyK5Y=";
+  vendorSha256 = "sha256-V5HQAKRFtHfJJzdQ8eutCpVmnOWe0yYKKnlGxphulAc=";
 
   doCheck = false;
 
