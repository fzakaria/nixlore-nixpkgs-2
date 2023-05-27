From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: 1.91.0 -> 2023-05-26
Date: Sat, 27 May 2023 04:50:20 +0000
Message-ID: <234357.patch.a47800f44669@nixpkgs.nixlore.dev>
In-Reply-To: <234357@nixpkgs.nixlore.dev>
References: <234357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234357/commits/a47800f44669eb74984bac8ba40d0e23f6094133
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please ignore, this is a test PR for checking whether the victoriametrics tests now pass in ofborg, as requested in https://github.com/NixOS/nixpkgs/pull/228961#issuecomment-1564001709
---
 pkgs/servers/nosql/victoriametrics/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/victoriametrics/default.nix b/pkgs/servers/nosql/victoriametrics/default.nix
index c9a1bf004121..6ab1897250a9 100644
--- a/pkgs/servers/nosql/victoriametrics/default.nix
+++ b/pkgs/servers/nosql/victoriametrics/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "VictoriaMetrics";
-  version = "1.89.1";
+  version = "2023-05-26";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-s5Fo0Bsy9cAoNLRMAYjNrSLJ0vX4HdbQ+T3cj6ebNPE=";
+    rev = "bf4711ecba7947150a73ef2af4eb7898db3f1e9b";
+    hash = "sha256-HfnmBEbasAJZGDdUCRgcsJZOnRdt/UJRQ4mCXx3m63I=";
   };
 
   vendorHash = null;
