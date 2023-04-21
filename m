From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xpdf: fix build failure
Date: Fri, 21 Apr 2023 21:54:31 +0000
Message-ID: <227511.patch.c50f47aef924@nixpkgs.nixlore.dev>
In-Reply-To: <227511@nixpkgs.nixlore.dev>
References: <227511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227511/commits/c50f47aef924424b824e81ef35c2b9f9313a67cb
X-GitHub-Login: ankit-gautam23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmake_version.patch failes to apply
---
 pkgs/applications/misc/xpdf/cmake_version.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/xpdf/cmake_version.patch b/pkgs/applications/misc/xpdf/cmake_version.patch
index 59a51f7506d5..17927d86c49e 100644
--- a/pkgs/applications/misc/xpdf/cmake_version.patch
+++ b/pkgs/applications/misc/xpdf/cmake_version.patch
@@ -8,7 +8,7 @@ https://cmake.org/cmake/help/v3.10/command/cmake_minimum_required.html
  #
  #========================================================================
  
--cmake_minimum_required(VERSION 2.8.8)
+-cmake_minimum_required(VERSION 2.8.12)
 +cmake_minimum_required(VERSION 3.1.0)
  
  project(xpdf)
