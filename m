From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] serious-proton: style nit
Date: Fri, 09 Jul 2021 09:48:38 +0000
Message-ID: <129739.patch.3236d09c3970@nixpkgs.nixlore.dev>
In-Reply-To: <129739@nixpkgs.nixlore.dev>
References: <129739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129739/commits/3236d09c397068c47eaccb715e5760c8eeb8b83d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../0001-bundle-system-glm-in-seriousproton.patch              | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/empty-epsilon/0001-bundle-system-glm-in-seriousproton.patch b/pkgs/games/empty-epsilon/0001-bundle-system-glm-in-seriousproton.patch
index 389d71311b9d..d59d548a4a46 100644
--- a/pkgs/games/empty-epsilon/0001-bundle-system-glm-in-seriousproton.patch
+++ b/pkgs/games/empty-epsilon/0001-bundle-system-glm-in-seriousproton.patch
@@ -16,7 +16,7 @@ index cbd68ca..730df82 100644
  endif()
  
 +
-+find_package(glm )
++find_package(glm)
 +
  add_subdirectory(src/Box2D)
  add_subdirectory(src/lua)
@@ -32,4 +32,3 @@ index cbd68ca..730df82 100644
          "$<$<AND:$<BOOL:${CMAKE_COMPILER_IS_GNUCC}>,$<OR:$<CONFIG:RelWithDebInfo>,$<CONFIG:Release>>>:-flto>"
 -- 
 2.31.1
-
