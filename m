From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerlab: 0.44.2 -> 0.44.3
Date: Mon, 28 Aug 2023 14:44:10 +0000
Message-ID: <251983.patch.e8efc18c45ea@nixpkgs.nixlore.dev>
In-Reply-To: <251983@nixpkgs.nixlore.dev>
References: <251983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251983/commits/e8efc18c45ea7fbab70c22c9988f14d2bef39103
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/srl-labs/containerlab/compare/v0.44.2...v0.44.3

Changelog: https://github.com/srl-labs/containerlab/releases/tag/v0.44.3
---
 pkgs/tools/networking/containerlab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/containerlab/default.nix b/pkgs/tools/networking/containerlab/default.nix
index 51879351fd818..ca9b54c5135a9 100644
--- a/pkgs/tools/networking/containerlab/default.nix
+++ b/pkgs/tools/networking/containerlab/default.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "containerlab";
-  version = "0.44.2";
+  version = "0.44.3";
 
   src = fetchFromGitHub {
     owner = "srl-labs";
     repo = "containerlab";
     rev = "v${version}";
-    hash = "sha256-W05FPyBAKnndrELXytrXzpfTcEtq3Q2RDvOQkKMpvwI=";
+    hash = "sha256-USQULAT1T40eyQHpU3YIdwl2PDG1IHm9ferXKsNVyLg=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
