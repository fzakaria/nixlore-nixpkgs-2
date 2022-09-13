From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] {temurin,adoptopenjdk}-bin: add alpine_linux os to generate-sources script
Date: Tue, 13 Sep 2022 11:23:17 +0000
Message-ID: <191062.patch.804209ab9ef2@nixpkgs.nixlore.dev>
In-Reply-To: <191062@nixpkgs.nixlore.dev>
References: <191062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191062/commits/804209ab9ef2be103bedb6409f4a9d222af18a07
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py | 2 +-
 pkgs/development/compilers/temurin-bin/generate-sources.py      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
index 1d030e3f1d26..5ff56b2bd299 100755
--- a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
+++ b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
@@ -8,7 +8,7 @@ import sys
 
 # openjdk15 is only for bootstrapping openjdk
 releases = ("openjdk8", "openjdk11", "openjdk13", "openjdk14", "openjdk15", "openjdk16", "openjdk17")
-oses = ("mac", "linux")
+oses = ("mac", "linux", "alpine_linux")
 types = ("jre", "jdk")
 impls = ("hotspot", "openj9")
 
diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
index ae3c06d1dfe4..7af35920efc6 100755
--- a/pkgs/development/compilers/temurin-bin/generate-sources.py
+++ b/pkgs/development/compilers/temurin-bin/generate-sources.py
@@ -7,7 +7,7 @@ import requests
 import sys
 
 feature_versions = (8, 11, 16, 17)
-oses = ("mac", "linux")
+oses = ("mac", "linux", "alpine-linux")
 types = ("jre", "jdk")
 impls = ("hotspot")
 
