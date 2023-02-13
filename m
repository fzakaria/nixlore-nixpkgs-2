From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] graalvmCEPackages.ruby-installable-svm: update comment about locale
Date: Mon, 13 Feb 2023 21:37:40 +0000
Message-ID: <216228.patch.a065de41acc8@nixpkgs.nixlore.dev>
In-Reply-To: <216228@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228/commits/a065de41acc840cbb2931a68f1177d8b6eddc2f0
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graalvm/community-edition/ruby-installable-svm.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix b/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
index e7f8f157db9e..381c895c2b3a 100644
--- a/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
@@ -26,7 +26,7 @@ graalvmCEPackages.buildGraalvmProduct rec {
 
   graalvmPhases.installCheckPhase = ''
     echo "Testing TruffleRuby"
-    # Hide warnings about wrong locale
+    # Fixup/silence warnings about wrong locale
     export LANG=C
     export LC_ALL=C
     $out/bin/ruby -e 'puts(1 + 1)'
