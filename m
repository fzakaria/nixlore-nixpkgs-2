From: "InfraBot" <infra@marigold.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ligo: 0.60.0 -> 0.64.1
Date: Thu, 27 Apr 2023 13:56:13 +0000
Message-ID: <228531.patch.c4a25e5e6801@nixpkgs.nixlore.dev>
In-Reply-To: <228531@nixpkgs.nixlore.dev>
References: <228531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228531/commits/c4a25e5e680107d2eccc60b00d6ef3073f985b0e
X-GitHub-Login: Marigold-infrabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 93ef913b4a7d..71192c0e1f8f 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -10,12 +10,12 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "ligo";
-  version = "0.60.0";
+  version = "0.64.1";
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
     rev = version;
-    sha256 = "sha256-gyMSpy+F3pF2Kv1ygUs20mrspJ6GtJ6ySyZD7zfZj2w=";
+    sha256 = "sha256-DrGDG8TOrBB7uDHeEK/2BKfhEZqiP2KU0/3NIld3zNQ=";
     fetchSubmodules = true;
   };
 
