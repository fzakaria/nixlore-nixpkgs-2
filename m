From: "D. Moonfire" <d.moonfire@moonfire.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: use lua5_3_compat
Date: Mon, 05 Dec 2022 02:04:20 +0000
Message-ID: <204577.patch.ebde28aaa77d@nixpkgs.nixlore.dev>
In-Reply-To: <204577@nixpkgs.nixlore.dev>
References: <204577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204577/commits/ebde28aaa77d142221c7ac2581eda62b608958bc
X-GitHub-Login: dmoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ceph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index be7d0dfb3407..fc5b53babd9c 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -15,7 +15,7 @@
 , nixosTests
 , cryptsetup
 , sqlite
-, lua
+, lua5_3_compat
 , icu
 , bzip2
 , doxygen
@@ -168,7 +168,7 @@ in rec {
       boost ceph-python-env libxml2 optYasm optLibatomic_ops optLibs3
       malloc zlib openldap lttng-ust babeltrace gperf gtest cunit
       snappy lz4 oath-toolkit leveldb libnl libcap_ng rdkafka
-      cryptsetup sqlite lua icu bzip2
+      cryptsetup sqlite lua5_3_compat icu bzip2
     ] ++ lib.optionals stdenv.isLinux [
       linuxHeaders util-linux libuuid udev keyutils liburing optLibaio optLibxfs optZfs
       # ceph 14
