From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openjfx-modular-sdk, openjfx-sdk: update homepage
Date: Sat, 27 Feb 2021 12:36:09 +0000
Message-ID: <114559.patch.3cb1d6633361@nixpkgs.nixlore.dev>
In-Reply-To: <114559@nixpkgs.nixlore.dev>
References: <114559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559/commits/3cb1d663336102bf09fc38d6c5720b45d2f6afa0
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/openjfx/11.nix | 4 ++--
 pkgs/development/compilers/openjdk/openjfx/16.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
index 374cebfe4bd6..dc44c6c7b0f5 100644
--- a/pkgs/development/compilers/openjdk/openjfx/11.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/11.nix
@@ -115,7 +115,7 @@ in {
     passthru.deps = deps;
 
     meta = with lib; {
-      homepage = "http://openjdk.java.net/projects/openjfx/";
+      homepage = "https://openjdk.java.net/projects/openjfx/";
       license = licenses.gpl2Classpath;
       description = "The next-generation Java client toolkit; unpacked SDK";
       maintainers = with maintainers; [ abbradar ];
@@ -131,7 +131,7 @@ in {
     '';
 
     meta = with lib; {
-      homepage = "http://openjdk.java.net/projects/openjfx/";
+      homepage = "https://openjdk.java.net/projects/openjfx/";
       license = licenses.gpl2Classpath;
       description = "The next-generation Java client toolkit; packed SDK";
       maintainers = with maintainers; [ abbradar ];
diff --git a/pkgs/development/compilers/openjdk/openjfx/16.nix b/pkgs/development/compilers/openjdk/openjfx/16.nix
index 9fded7703cdd..8076323751d7 100644
--- a/pkgs/development/compilers/openjdk/openjfx/16.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/16.nix
@@ -115,7 +115,7 @@ in {
     passthru.deps = deps;
 
     meta = with lib; {
-      homepage = "http://openjdk.java.net/projects/openjfx/";
+      homepage = "https://openjdk.java.net/projects/openjfx/";
       license = licenses.gpl2Classpath;
       description = "The next-generation Java client toolkit; unpacked SDK";
       maintainers = with maintainers; [ abbradar ];
@@ -131,7 +131,7 @@ in {
     '';
 
     meta = with lib; {
-      homepage = "http://openjdk.java.net/projects/openjfx/";
+      homepage = "https://openjdk.java.net/projects/openjfx/";
       license = licenses.gpl2Classpath;
       description = "The next-generation Java client toolkit; packed SDK";
       maintainers = with maintainers; [ abbradar ];
