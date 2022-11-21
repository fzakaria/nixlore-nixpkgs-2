From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tensorflow-bin: 2.8.1 -> 2.8.4
Date: Mon, 21 Nov 2022 23:40:28 +0000
Message-ID: <202269.patch.d5b06b2fadee@nixpkgs.nixlore.dev>
In-Reply-To: <202269@nixpkgs.nixlore.dev>
References: <202269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202269/commits/d5b06b2fadeeba166c3de20ef78f4d0ae780b917
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorflow/binary-hashes.nix              | 50 +++++++++----------
 .../python-modules/tensorflow/prefetcher.sh   |  2 +-
 2 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/binary-hashes.nix b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
index 2459ab02cf43..e13288898a47 100644
--- a/pkgs/development/python-modules/tensorflow/binary-hashes.nix
+++ b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
@@ -1,51 +1,51 @@
 {
-version = "2.8.1";
+version = "2.8.4";
 linux_py_37_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.8.1-cp37-cp37m-manylinux2010_x86_64.whl";
-  sha256 = "0m8imb75fxpbgy1kn8yr9khhyllbxs5nvglviwpn9yr9741l4szj";
+  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.8.4-cp37-cp37m-manylinux2010_x86_64.whl";
+  sha256 = "00xjz7lcbi8hh02vh7pwdswm6gm56ggwaqharsdcwyni9mrmfwwi";
 };
 linux_py_38_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.8.1-cp38-cp38-manylinux2010_x86_64.whl";
-  sha256 = "01ppmal5nlmqqk0c5wv29b7rkbyqkjczbz30dli8g388yiq33hyg";
+  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.8.4-cp38-cp38-manylinux2010_x86_64.whl";
+  sha256 = "1if9agdxsh11hc13zlphcl8ggdi6kj3g6lg1a0kya80mhg312p1l";
 };
 linux_py_39_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.8.1-cp39-cp39-manylinux2010_x86_64.whl";
-  sha256 = "1ifv4i1y0333srg149s8rv4j7nwxig8iq2mvy2ckq82dlm8z5inm";
+  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.8.4-cp39-cp39-manylinux2010_x86_64.whl";
+  sha256 = "03rwg6pb43r8ci6h04mk6hs0rcgh68gn17n9rj9c3p4liglvmav8";
 };
 linux_py_310_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.8.1-cp310-cp310-manylinux2010_x86_64.whl";
-  sha256 = "1jcb3gcc9walmj7px3bbj25j9grmmckbaz0bl75zardd5j0spkrh";
+  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.8.4-cp310-cp310-manylinux2010_x86_64.whl";
+  sha256 = "1vylmw7r7w2hks2hslrw0l2f8yny0ar6yhaj2jw9ldg9chqr77my";
 };
 linux_py_37_gpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.8.1-cp37-cp37m-manylinux2010_x86_64.whl";
-  sha256 = "1fgdlharsggyyd3fgl03s51nn09v8qlp50j05s01zvcl03syxdvx";
+  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.8.4-cp37-cp37m-manylinux2010_x86_64.whl";
+  sha256 = "1cq8im6pz23zsz6i9p3il513jqk9yhlqi49z9gq003qq4zn8bfgi";
 };
 linux_py_38_gpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.8.1-cp38-cp38-manylinux2010_x86_64.whl";
-  sha256 = "0hvvly7ivi0csar6454xyql3md35w4w2a6hqrcazcwn1wmlfxc87";
+  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.8.4-cp38-cp38-manylinux2010_x86_64.whl";
+  sha256 = "1waladsmwqagzijaf0lqbsw2xs4n4hzl8qy0sh8713g5csb2dfi2";
 };
 linux_py_39_gpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.8.1-cp39-cp39-manylinux2010_x86_64.whl";
-  sha256 = "0zj9yb8crbbn2zdvga7452wn0d2pyl1qhnghz2vrz116f1p6awrh";
+  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.8.4-cp39-cp39-manylinux2010_x86_64.whl";
+  sha256 = "0kw6g4lim9lpkk77x4jj5sx9ry0psab3i6q3mkik5ymfhnf2pryv";
 };
 linux_py_310_gpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.8.1-cp310-cp310-manylinux2010_x86_64.whl";
-  sha256 = "06a6mz04jzaa3kkmqpvkkn34sm6mskqpl9r2rksnc1l86wja6dp1";
+  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.8.4-cp310-cp310-manylinux2010_x86_64.whl";
+  sha256 = "0rc3xanvprrmn7l81yydw0qq9c3syrri1l2s3f1hpglkfcd8p1z5";
 };
 mac_py_37_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.8.1-cp37-cp37m-macosx_10_14_x86_64.whl";
-  sha256 = "0qkikqwy9w0l6jyfp3m369kqbz4h6wjgiai51037dd5pis9swr0x";
+  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.8.4-cp37-cp37m-macosx_10_14_x86_64.whl";
+  sha256 = "18hjj9i4hfxxy40d3r988ibwxqwcnzb98j5vyrmgbqxzyyd207c1";
 };
 mac_py_38_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.8.1-cp38-cp38-macosx_10_14_x86_64.whl";
-  sha256 = "0zafzd8209hl0p1hfk5s01j110cvcyp2v5mnxbi6r8h3i3zh364v";
+  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.8.4-cp38-cp38-macosx_10_14_x86_64.whl";
+  sha256 = "1g9swlyylz1dkbwr9b8n03hf48wpy7ihdjv5hzdi6fpap8g56j89";
 };
 mac_py_39_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.8.1-cp39-cp39-macosx_10_14_x86_64.whl";
-  sha256 = "0870xia60kasxbpn9fw2kjcwqn5c8gi3icjzl8zwwifvbf7qlzmj";
+  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.8.4-cp39-cp39-macosx_10_14_x86_64.whl";
+  sha256 = "1q1adx79bl16mrsv86lvs6x8d7nwbxhxbasqjajbwaylcqqfzfv3";
 };
 mac_py_310_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.8.1-cp310-cp310-macosx_10_14_x86_64.whl";
-  sha256 = "0wwdzygpb8v32axg75lrljrdlygiqqv49zyq1id5z80fzhcxsijh";
+  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.8.4-cp310-cp310-macosx_10_14_x86_64.whl";
+  sha256 = "0csqnzkqbx54mzx68zqb44v9m5697vbp41bnk3m5nnjlcrjj2ncc";
 };
 }
diff --git a/pkgs/development/python-modules/tensorflow/prefetcher.sh b/pkgs/development/python-modules/tensorflow/prefetcher.sh
index 607313ae87ef..6eddee318662 100755
--- a/pkgs/development/python-modules/tensorflow/prefetcher.sh
+++ b/pkgs/development/python-modules/tensorflow/prefetcher.sh
@@ -1,6 +1,6 @@
 #!/usr/bin/env bash
 
-version="2.8.1"
+version="2.8.4"
 
 bucket="https://storage.googleapis.com/tensorflow"
 
