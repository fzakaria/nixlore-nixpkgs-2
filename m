From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] kpurpose: remove patch applied upstream
Date: Tue, 24 Nov 2020 22:05:31 +0000
Message-ID: <104810.patch.59f649840c4a@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810/commits/59f649840c4ad3f687ce84dea89899b275008b1d
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/purpose.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/purpose.nix b/pkgs/development/libraries/kde-frameworks/purpose.nix
index 662333512fe7..6f1527da7787 100644
--- a/pkgs/development/libraries/kde-frameworks/purpose.nix
+++ b/pkgs/development/libraries/kde-frameworks/purpose.nix
@@ -8,12 +8,6 @@ mkDerivation {
   name = "purpose";
   meta = { maintainers = [ lib.maintainers.bkchr ]; };
   nativeBuildInputs = [ extra-cmake-modules ];
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/KDE/purpose/commit/b3842a0941858792e997bb35b679a3fdf3ef54ca.patch";
-      sha256 = "14brpryrrfrli1amk4flpnd03wr4zyycpiirndn9sjz0krqlgf3j";
-    })
-  ];
   buildInputs = [
     qtbase qtdeclarative kconfig kcoreaddons
     ki18n kio kirigami2
