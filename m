From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openjfx-modular-sdk, openjfx-sdk: update license
Date: Sat, 27 Feb 2021 12:36:08 +0000
Message-ID: <114559.patch.05327b0668ba@nixpkgs.nixlore.dev>
In-Reply-To: <114559@nixpkgs.nixlore.dev>
References: <114559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559/commits/05327b0668bad0fe843641227898fe43e84a9630
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/openjfx/11.nix | 4 ++--
 pkgs/development/compilers/openjdk/openjfx/16.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
index 062b036424a1..374cebfe4bd6 100644
--- a/pkgs/development/compilers/openjdk/openjfx/11.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/11.nix
@@ -116,7 +116,7 @@ in {
 
     meta = with lib; {
       homepage = "http://openjdk.java.net/projects/openjfx/";
-      license = licenses.gpl2;
+      license = licenses.gpl2Classpath;
       description = "The next-generation Java client toolkit; unpacked SDK";
       maintainers = with maintainers; [ abbradar ];
       platforms = [ "i686-linux" "x86_64-linux" ];
@@ -132,7 +132,7 @@ in {
 
     meta = with lib; {
       homepage = "http://openjdk.java.net/projects/openjfx/";
-      license = licenses.gpl2;
+      license = licenses.gpl2Classpath;
       description = "The next-generation Java client toolkit; packed SDK";
       maintainers = with maintainers; [ abbradar ];
       platforms = [ "i686-linux" "x86_64-linux" ];
diff --git a/pkgs/development/compilers/openjdk/openjfx/16.nix b/pkgs/development/compilers/openjdk/openjfx/16.nix
index 09903c40fbf4..9fded7703cdd 100644
--- a/pkgs/development/compilers/openjdk/openjfx/16.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/16.nix
@@ -116,7 +116,7 @@ in {
 
     meta = with lib; {
       homepage = "http://openjdk.java.net/projects/openjfx/";
-      license = licenses.gpl2;
+      license = licenses.gpl2Classpath;
       description = "The next-generation Java client toolkit; unpacked SDK";
       maintainers = with maintainers; [ abbradar ];
       platforms = [ "i686-linux" "x86_64-linux" ];
@@ -132,7 +132,7 @@ in {
 
     meta = with lib; {
       homepage = "http://openjdk.java.net/projects/openjfx/";
-      license = licenses.gpl2;
+      license = licenses.gpl2Classpath;
       description = "The next-generation Java client toolkit; packed SDK";
       maintainers = with maintainers; [ abbradar ];
       platforms = [ "i686-linux" "x86_64-linux" ];
