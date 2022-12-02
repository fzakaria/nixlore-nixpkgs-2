From: "Jonathan Reeve" <jon.reeve@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ammonite: and scala: make Scala 3 the default
Date: Fri, 02 Dec 2022 16:34:09 +0000
Message-ID: <204141.patch.ca06d5f3539d@nixpkgs.nixlore.dev>
In-Reply-To: <204141@nixpkgs.nixlore.dev>
References: <204141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204141/commits/ca06d5f3539d5583b477436ec53f85817d04097f
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2349dcb0a419..147806f678c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2458,7 +2458,7 @@ with pkgs;
     ammonite_2_12
     ammonite_2_13
     ammonite_3_2;
-  ammonite = if scala == scala_2_13 then ammonite_2_13 else ammonite_3_2;
+  ammonite = ammonite_3_2;
 
   amp = callPackage ../applications/editors/amp {};
 
@@ -15428,7 +15428,7 @@ with pkgs;
   # deprecated
   dotty = scala_3;
 
-  scala = scala_2_13;
+  scala = scala_3;
   scala-runners = callPackage ../development/compilers/scala-runners {
     coursier = coursier.override { jre = jdk8; };
   };
