From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] eiwd: 2.3-1 -> 2.4-1
Date: Tue, 03 Jan 2023 04:56:49 +0000
Message-ID: <208844.patch.3471586cf425@nixpkgs.nixlore.dev>
In-Reply-To: <208844@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844/commits/3471586cf4252cbc24b5cebcf266730e420950e9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/eiwd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/eiwd/default.nix b/pkgs/os-specific/linux/eiwd/default.nix
index eabcb4d24d93..a28f169dc93e 100644
--- a/pkgs/os-specific/linux/eiwd/default.nix
+++ b/pkgs/os-specific/linux/eiwd/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eiwd";
-  version = "2.3-1";
+  version = "2.4-1";
 
   src = fetchFromGitHub {
     owner = "illiliti";
     repo = "eiwd";
     rev = finalAttrs.version;
-    hash = "sha256-chWsIquLoN7SSVuwQq996n+05cYP3vSivTRCE+uVcHg=";
+    hash = "sha256-PEqgjvd14IFJyKtJ0mWz8Bwba7R+oLTXm+vY5IrA8Ac=";
     fetchSubmodules = true;
   };
 
