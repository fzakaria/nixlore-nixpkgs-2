From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samuela packages: add mandatory PR notice
Date: Thu, 04 Aug 2022 00:30:11 +0000
Message-ID: <185079.patch.0e75f96100cc@nixpkgs.nixlore.dev>
In-Reply-To: <185079@nixpkgs.nixlore.dev>
References: <185079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185079/commits/0e75f96100cc0eff61b7a6b6308cb2074baee327
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adjusttext/default.nix    | 7 +++++++
 pkgs/development/python-modules/augmax/default.nix        | 7 +++++++
 pkgs/development/python-modules/dm-tree/default.nix       | 7 +++++++
 pkgs/development/python-modules/fastavro/default.nix      | 7 +++++++
 pkgs/development/python-modules/ffcv/default.nix          | 7 +++++++
 pkgs/development/python-modules/functorch/default.nix     | 7 +++++++
 pkgs/development/python-modules/hdfs/default.nix          | 7 +++++++
 pkgs/development/python-modules/in-place/default.nix      | 7 +++++++
 pkgs/development/python-modules/invocations/default.nix   | 7 +++++++
 pkgs/development/python-modules/jax/default.nix           | 7 +++++++
 pkgs/development/python-modules/jaxlib/bin.nix            | 8 ++++++++
 pkgs/development/python-modules/mizani/default.nix        | 7 +++++++
 .../development/python-modules/ml-collections/default.nix | 7 +++++++
 .../python-modules/pytorch-pfn-extras/default.nix         | 7 +++++++
 pkgs/development/python-modules/releases/default.nix      | 7 +++++++
 pkgs/development/python-modules/servefile/default.nix     | 7 +++++++
 .../python-modules/torch-tb-profiler/default.nix          | 7 +++++++
 pkgs/development/python-modules/wandb/default.nix         | 7 +++++++
 pkgs/development/python-modules/yaspin/default.nix        | 7 +++++++
 19 files changed, 134 insertions(+)

diff --git a/pkgs/development/python-modules/adjusttext/default.nix b/pkgs/development/python-modules/adjusttext/default.nix
index fd4fb79a5999..d42523efdbe6 100644
--- a/pkgs/development/python-modules/adjusttext/default.nix
+++ b/pkgs/development/python-modules/adjusttext/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { lib
 , buildPythonPackage
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
index cda3ff5fbcd2..9734798eb308 100644
--- a/pkgs/development/python-modules/augmax/default.nix
+++ b/pkgs/development/python-modules/augmax/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , einops
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
index 04feb7de93f3..5cbfd19dcd48 100644
--- a/pkgs/development/python-modules/dm-tree/default.nix
+++ b/pkgs/development/python-modules/dm-tree/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { stdenv
 , abseil-cpp
 , absl-py
diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
index 883acef11b92..300a40666f8c 100644
--- a/pkgs/development/python-modules/fastavro/default.nix
+++ b/pkgs/development/python-modules/fastavro/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , cython
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
index 08f80d198e4e..def8b2841931 100644
--- a/pkgs/development/python-modules/ffcv/default.nix
+++ b/pkgs/development/python-modules/ffcv/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , fetchFromGitHub
 , lib
diff --git a/pkgs/development/python-modules/functorch/default.nix b/pkgs/development/python-modules/functorch/default.nix
index 53860d2c2b49..c34b400b7c66 100644
--- a/pkgs/development/python-modules/functorch/default.nix
+++ b/pkgs/development/python-modules/functorch/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , expecttest
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
index 05faf08bc5e4..379c591ca241 100644
--- a/pkgs/development/python-modules/hdfs/default.nix
+++ b/pkgs/development/python-modules/hdfs/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , docopt
 , fastavro
diff --git a/pkgs/development/python-modules/in-place/default.nix b/pkgs/development/python-modules/in-place/default.nix
index 6490aea35983..368a6754ccc0 100644
--- a/pkgs/development/python-modules/in-place/default.nix
+++ b/pkgs/development/python-modules/in-place/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , fetchFromGitHub
 , lib
diff --git a/pkgs/development/python-modules/invocations/default.nix b/pkgs/development/python-modules/invocations/default.nix
index fef497739cbf..de999d3850c4 100644
--- a/pkgs/development/python-modules/invocations/default.nix
+++ b/pkgs/development/python-modules/invocations/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { lib
 , buildPythonPackage
 , blessings
diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index e4e9139216e1..97bfe56219a3 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { lib
 , absl-py
 , blas
diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index a041edbd2cc6..eeef57222bea 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -1,3 +1,11 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
+
 # For the moment we only support the CPU and GPU backends of jaxlib. The TPU
 # backend will require some additional work. Those wheels are located here:
 # https://storage.googleapis.com/jax-releases/libtpu_releases.html.
diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index 8cd4eb98330b..ba4c64b01a5c 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { lib
 , buildPythonPackage
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
index ffa3a6ade32e..879bcb0fbc20 100644
--- a/pkgs/development/python-modules/ml-collections/default.nix
+++ b/pkgs/development/python-modules/ml-collections/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { absl-py
 , buildPythonPackage
 , contextlib2
diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index 2da1536a6f64..29dedebf4559 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , fetchFromGitHub
 , lib
diff --git a/pkgs/development/python-modules/releases/default.nix b/pkgs/development/python-modules/releases/default.nix
index 9c1fc34cae46..756f9a010034 100644
--- a/pkgs/development/python-modules/releases/default.nix
+++ b/pkgs/development/python-modules/releases/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , fetchFromGitHub
 , lib
diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
index 8fdd294b506f..daf1c0d1b8e2 100644
--- a/pkgs/development/python-modules/servefile/default.nix
+++ b/pkgs/development/python-modules/servefile/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { stdenv
 , buildPythonPackage
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/torch-tb-profiler/default.nix b/pkgs/development/python-modules/torch-tb-profiler/default.nix
index 284391061367..5b71315c8a90 100644
--- a/pkgs/development/python-modules/torch-tb-profiler/default.nix
+++ b/pkgs/development/python-modules/torch-tb-profiler/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , fetchFromGitHub
 , lib
diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index fc6dbadaecb6..82432c55d587 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { lib
 , stdenv
 , azure-core
diff --git a/pkgs/development/python-modules/yaspin/default.nix b/pkgs/development/python-modules/yaspin/default.nix
index 012ee677ae0e..1ceff32b2ee2 100644
--- a/pkgs/development/python-modules/yaspin/default.nix
+++ b/pkgs/development/python-modules/yaspin/default.nix
@@ -1,3 +1,10 @@
+################################################################################
+# WARNING: Changes made to this file MUST go through the usual PR review process
+#          and MUST be approved by a member of `meta.maintainers` before
+#          merging. Commits attempting to circumvent the PR review process -- as
+#          part of python-updates or otheriwse -- will be reverted without
+#          notice.
+################################################################################
 { buildPythonPackage
 , fetchFromGitHub
 , lib
