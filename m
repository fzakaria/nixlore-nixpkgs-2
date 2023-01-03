From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.chiavdf: 1.0.7 -> 1.0.8
Date: Tue, 03 Jan 2023 23:50:32 +0000
Message-ID: <208955.patch.7c5f496ea9b8@nixpkgs.nixlore.dev>
In-Reply-To: <208955@nixpkgs.nixlore.dev>
References: <208955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208955/commits/7c5f496ea9b8e9b99ffe37c105ef4a1a1fcdfcba
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chiavdf/dont_fetch_dependencies.patch      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chiavdf/dont_fetch_dependencies.patch b/pkgs/development/python-modules/chiavdf/dont_fetch_dependencies.patch
index 9b49db81fcf5..1bcea2e68b31 100644
--- a/pkgs/development/python-modules/chiavdf/dont_fetch_dependencies.patch
+++ b/pkgs/development/python-modules/chiavdf/dont_fetch_dependencies.patch
@@ -1,5 +1,5 @@
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index c975128..a9f6910 100644
+index fb92c4d..9fa52ef 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
 @@ -31,8 +31,7 @@ include(FetchContent)
@@ -7,7 +7,7 @@ index c975128..a9f6910 100644
  FetchContent_Declare(
    pybind11-src
 -  GIT_REPOSITORY https://github.com/pybind/pybind11.git
--  GIT_TAG        v2.6.2
+-  GIT_TAG        v2.10.0
 +  SOURCE_DIR @pybind11_src@
  )
  FetchContent_MakeAvailable(pybind11-src)
