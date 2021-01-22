From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] kfilemetadata: upgrade patch
Date: Fri, 22 Jan 2021 20:40:11 +0000
Message-ID: <110536.patch.15fd83232c18@nixpkgs.nixlore.dev>
In-Reply-To: <110536@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536/commits/15fd83232c18905be84b477425cd5856ce5b6d35
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 .../kde-frameworks/kfilemetadata/cmake-install-paths.patch      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kfilemetadata/cmake-install-paths.patch b/pkgs/development/libraries/kde-frameworks/kfilemetadata/cmake-install-paths.patch
index 732f7b69c828..daeaf222b630 100644
--- a/pkgs/development/libraries/kde-frameworks/kfilemetadata/cmake-install-paths.patch
+++ b/pkgs/development/libraries/kde-frameworks/kfilemetadata/cmake-install-paths.patch
@@ -6,7 +6,7 @@ Index: kfilemetadata-5.18.0/src/CMakeLists.txt
  
  install(EXPORT KF5FileMetaDataTargets
          NAMESPACE KF5::
--        DESTINATION ${LIB_INSTALL_DIR}/cmake/KF5FileMetaData
+-        DESTINATION ${KDE_INSTALL_LIBDIR}/cmake/KF5FileMetaData
 +        DESTINATION ${KDE_INSTALL_FULL_CMAKEPACKAGEDIR}/KF5FileMetaData
          FILE KF5FileMetaDataTargets.cmake)
  
