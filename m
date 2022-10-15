From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_jdbc: 42.2.20 -> 42.5.0
Date: Sat, 15 Oct 2022 00:43:10 +0000
Message-ID: <196072.patch.b69e4249b96e@nixpkgs.nixlore.dev>
In-Reply-To: <196072@nixpkgs.nixlore.dev>
References: <196072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196072/commits/b69e4249b96ea514bd28da3af33fd59584448268
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-31197 and CVE-2022-21724.

https://jdbc.postgresql.org/changelogs/2021-10-18-42.3.0-release/
https://jdbc.postgresql.org/changelogs/2022-06-09-42.4.0-release/
https://jdbc.postgresql.org/changelogs/2022-08-03-42.4.1-release/
https://jdbc.postgresql.org/changelogs/2022-08-17-42.4.2-release/
https://jdbc.postgresql.org/changelogs/2022-08-24-42.5.0-release/
(cherry picked from commit 6def56c5e7483724f5ac12880c698f8ca03bb955)
---
 pkgs/development/java-modules/postgresql_jdbc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/java-modules/postgresql_jdbc/default.nix b/pkgs/development/java-modules/postgresql_jdbc/default.nix
index f58441beedbf..7c20e42d4cc9 100644
--- a/pkgs/development/java-modules/postgresql_jdbc/default.nix
+++ b/pkgs/development/java-modules/postgresql_jdbc/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "postgresql-jdbc";
-  version = "42.2.20";
+  version = "42.5.0";
 
   src = fetchMavenArtifact {
     artifactId = "postgresql";
     groupId = "org.postgresql";
-    sha256 = "0kjilsrz9shymfki48kg1q84la1870ixlh2lnfw347x8mqw2k2vh";
+    sha256 = "sha256-pNGLWrGuuShaixezZfQk8mhEUinKv45BIRXbYVK33uM=";
     inherit version;
   };
 
