From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] openjdk: correct license
Date: Thu, 03 Jun 2021 13:39:56 +0000
Message-ID: <125498.patch.9dc58496dd0d@nixpkgs.nixlore.dev>
In-Reply-To: <125498@nixpkgs.nixlore.dev>
References: <125498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125498/commits/9dc58496dd0d5657eccac4aea9031f39b9de59ab
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/meta.nix b/pkgs/development/compilers/openjdk/meta.nix
index ee4d6e23d791..12fe50e17672 100644
--- a/pkgs/development/compilers/openjdk/meta.nix
+++ b/pkgs/development/compilers/openjdk/meta.nix
@@ -1,6 +1,6 @@
 lib: with lib; {
   homepage = "http://openjdk.java.net/";
-  license = licenses.gpl2;
+  license = licenses.gpl2Only;
   description = "The open-source Java Development Kit";
   maintainers = with maintainers; [ edwtjo asbachb ];
   platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" "armv6l-linux" ];
