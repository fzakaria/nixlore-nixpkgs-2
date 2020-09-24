From: "Marco Farrugia" <afmarco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] format
Date: Thu, 24 Sep 2020 03:21:47 +0000
Message-ID: <98611.patch.9abecc0b50ec@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611/commits/9abecc0b50eccf957cd72bad671b81a721d87786
X-GitHub-Login: mfarrugi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/bazel_3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
index 1aed3fe44297..0b5a7362ded1 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
@@ -143,7 +143,7 @@ let
       build --override_repository=${remote_java_tools.name}=${remote_java_tools}
       fetch --override_repository=${remote_java_tools.name}=${remote_java_tools}
       query --override_repository=${remote_java_tools.name}=${remote_java_tools}
-      
+
       # Provide a default java toolchain, this will be the same as ${runJdk}
       build --host_javabase='@local_jdk//:jdk'
 
