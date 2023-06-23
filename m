From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] fbgemm: bump patches
Date: Fri, 23 Jun 2023 05:09:07 +0000
Message-ID: <239291.patch.1097f47f442b@nixpkgs.nixlore.dev>
In-Reply-To: <239291@nixpkgs.nixlore.dev>
References: <239291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291/commits/1097f47f442b4aba79b42335e19013648aa3fcaf
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/fbgemm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/fbgemm/default.nix b/pkgs/development/libraries/science/math/fbgemm/default.nix
index 0e345a4ed736..05bd246712af 100644
--- a/pkgs/development/libraries/science/math/fbgemm/default.nix
+++ b/pkgs/development/libraries/science/math/fbgemm/default.nix
@@ -33,14 +33,14 @@ in
     src = fetchFromGitHub {
       owner = "pytorch";
       repo = finalAttrs.pname;
-      rev = "eea011607fed1b8f2527dca3385fed94001d4227";
+      rev = "d43717ad9f62c30a89a31d537303e7d5970c1018";
       fetchSubmodules = true;
-      hash = "sha256-PiMd+3EDKRJ/RrU3B9yduEK+lbVt2k2miRMx+ys+PSc=";
+      hash = "sha256-oZE7B23AtJYfSxYbNHlsDo/KHPWCf9FEfirTHD1guAo=";
     };
     patches = [
       (fetchpatch {
         url = "https://github.com/pytorch/FBGEMM/pull/1859.patch";
-        hash = "sha256-io3fgLhx8e2TrH3mu9GE7jnnWuB5Nq0uyP21nvBX6zg=";
+        hash = "sha256-Yme+im/6kZskWgi8LuJvQVTnTE0uKqmBErYlxGU0bLU=";
       })
     ];
     nativeBuildInputs = [
