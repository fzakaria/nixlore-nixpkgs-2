From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] openjdk: update meta.homepage
Date: Thu, 03 Jun 2021 13:39:57 +0000
Message-ID: <125498.patch.ec9b2e2424f6@nixpkgs.nixlore.dev>
In-Reply-To: <125498@nixpkgs.nixlore.dev>
References: <125498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125498/commits/ec9b2e2424f69dd25a0141cc9719403511a65767
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/meta.nix b/pkgs/development/compilers/openjdk/meta.nix
index 12fe50e17672..d635d5c01e6b 100644
--- a/pkgs/development/compilers/openjdk/meta.nix
+++ b/pkgs/development/compilers/openjdk/meta.nix
@@ -1,5 +1,5 @@
 lib: with lib; {
-  homepage = "http://openjdk.java.net/";
+  homepage = "https://openjdk.java.net/";
   license = licenses.gpl2Only;
   description = "The open-source Java Development Kit";
   maintainers = with maintainers; [ edwtjo asbachb ];
