From: "Ankit Gautam" <96822153+ankit-gautam23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xpdf: suggested one command line argument #227493
Date: Fri, 21 Apr 2023 21:54:32 +0000
Message-ID: <227511.patch.b46e104d6a2b@nixpkgs.nixlore.dev>
In-Reply-To: <227511@nixpkgs.nixlore.dev>
References: <227511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227511/commits/b46e104d6a2b9a18b37a337c7fbf95c55202b207
X-GitHub-Login: ankit-gautam23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xpdf/cmake_version.patch | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/xpdf/cmake_version.patch b/pkgs/applications/misc/xpdf/cmake_version.patch
index 17927d86c49e..cd74686525bd 100644
--- a/pkgs/applications/misc/xpdf/cmake_version.patch
+++ b/pkgs/applications/misc/xpdf/cmake_version.patch
@@ -7,6 +7,8 @@ https://cmake.org/cmake/help/v3.10/command/cmake_minimum_required.html
 @@ -8,7 +8,7 @@
  #
  #========================================================================
+#  One can use this command line argument also 
+#  git apply --ignore-space-change --ignore-whitespace cmake_version.patch
  
 -cmake_minimum_required(VERSION 2.8.12)
 +cmake_minimum_required(VERSION 3.1.0)
