From: "InfraBot" <infra@marigold.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ligo: 0.60.0 -> 0.63.2
Date: Thu, 30 Mar 2023 20:54:31 +0000
Message-ID: <223962.patch.9a3c90464a2d@nixpkgs.nixlore.dev>
In-Reply-To: <223962@nixpkgs.nixlore.dev>
References: <223962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223962/commits/9a3c90464a2da361d5920073eb44db33495fdac2
X-GitHub-Login: Marigold-infrabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 93ef913b4a7d..efa20930e0c1 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -10,12 +10,12 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "ligo";
-  version = "0.60.0";
+  version = "0.63.2";
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
     rev = version;
-    sha256 = "sha256-gyMSpy+F3pF2Kv1ygUs20mrspJ6GtJ6ySyZD7zfZj2w=";
+    sha256 = "sha256-VR8ceCRiSaOteVkd6WfTzzYnpeBbCfDltSknx8mwuS4=";
     fetchSubmodules = true;
   };
 
