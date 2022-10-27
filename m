From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.fzf: init at 0.15.0
Date: Thu, 27 Oct 2022 05:43:10 +0000
Message-ID: <198009.patch.1adcc30ff9b8@nixpkgs.nixlore.dev>
In-Reply-To: <198009@nixpkgs.nixlore.dev>
References: <198009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198009/commits/1adcc30ff9b85d4bd85aae85c73275aae7b4c905
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.15.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.15.nix b/pkgs/development/ocaml-modules/janestreet/0.15.nix
index 24e27d24e8d1..b922acc6885c 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.15.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.15.nix
@@ -362,6 +362,14 @@ with self;
     propagatedBuildInputs = [ core ppx_jane ];
   };
 
+  fzf = janePackage {
+    pname = "fzf";
+    minimumOCamlVersion = "4.08";
+    hash = "1ha0i6dx5bgwzbdi4rn98wjwi2imv5p2i7qs7hy0c6cmg88xbdry";
+    meta.description = "A library for running the fzf command line tool";
+    propagatedBuildInputs = [ async core_kernel ppx_jane ];
+  };
+
   higher_kinded = janePackage {
     pname = "higher_kinded";
     minimumOCamlVersion = "4.09";
