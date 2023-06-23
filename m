From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] wip bump patches and rebase
Date: Fri, 23 Jun 2023 05:09:04 +0000
Message-ID: <239291.patch.a3425a13f3db@nixpkgs.nixlore.dev>
In-Reply-To: <239291@nixpkgs.nixlore.dev>
References: <239291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291/commits/a3425a13f3db1257dc639331f594706a3703bfeb
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/fbgemm/default.nix  | 2 +-
 pkgs/development/libraries/science/math/xnnpack/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/fbgemm/default.nix b/pkgs/development/libraries/science/math/fbgemm/default.nix
index d7c1a2879858..0e345a4ed736 100644
--- a/pkgs/development/libraries/science/math/fbgemm/default.nix
+++ b/pkgs/development/libraries/science/math/fbgemm/default.nix
@@ -40,7 +40,7 @@ in
     patches = [
       (fetchpatch {
         url = "https://github.com/pytorch/FBGEMM/pull/1859.patch";
-        hash = "sha256-htt1oDTLet1t9QUUcChf7pbC+WgMwnvMDB4xaWjh/D0=";
+        hash = "sha256-io3fgLhx8e2TrH3mu9GE7jnnWuB5Nq0uyP21nvBX6zg=";
       })
     ];
     nativeBuildInputs = [
diff --git a/pkgs/development/libraries/science/math/xnnpack/default.nix b/pkgs/development/libraries/science/math/xnnpack/default.nix
index 36f2bec43b0b..a6c088dbca5f 100644
--- a/pkgs/development/libraries/science/math/xnnpack/default.nix
+++ b/pkgs/development/libraries/science/math/xnnpack/default.nix
@@ -33,7 +33,7 @@ in
     patches = [
       (fetchpatch {
         url = "https://github.com/google/XNNPACK/pull/5031.patch";
-        hash = "sha256-6cJ5bi59G5XfTDdCy83bLPlm3LMAK7Mg6eyk3QMAt5A=";
+        hash = "sha256-orYdannNK9yO+T+aKIWlXwodjVoBVRtuZ0cNdRB7AVo=";
       })
     ];
     nativeBuildInputs = [
