From: "Xiami" <i@f2light.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/zookeeper: Update doc with suggested description
Date: Tue, 19 Apr 2022 11:20:37 +0000
Message-ID: <169310.patch.3e5e584c1f75@nixpkgs.nixlore.dev>
In-Reply-To: <169310@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310/commits/3e5e584c1f7589e3525101df32a04fb76b3fe77c
X-GitHub-Login: Xiami2012
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2205.section.xml | 7 ++++---
 nixos/doc/manual/release-notes/rl-2205.section.md          | 4 ++--
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 524d0d7945a5..e8155410ead3 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1311,9 +1311,10 @@
         <para>
           <literal>services.zookeeper</literal> has a new option
           <literal>jre</literal> for specifying the JRE to start
-          zookeeper with. It defaults to the JRE built with
-          <literal>pkgs.zookeeper</literal> instead of
-          <literal>pkgs.jre</literal>.
+          zookeeper with. It defaults to the JRE that
+          <literal>pkgs.zookeeper</literal> was wrapped with, instead of
+          <literal>pkgs.jre</literal>. This changes the JRE to
+          <literal>pkgs.jdk11_headless</literal> by default.
         </para>
       </listitem>
       <listitem>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 4360f04afa46..5ce11ba2afe2 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -519,8 +519,8 @@ In addition to numerous new and upgraded packages, this release has the followin
   commands from `otelcontribcol` to `otelcorecol` and enjoy a 7x smaller binary.
 
 - `services.zookeeper` has a new option `jre` for specifying the JRE to start
-  zookeeper with. It defaults to the JRE built with `pkgs.zookeeper` instead of
-  `pkgs.jre`.
+  zookeeper with. It defaults to the JRE that `pkgs.zookeeper` was wrapped with,
+  instead of `pkgs.jre`. This changes the JRE to `pkgs.jdk11_headless` by default.
 
 - `pkgs.pgadmin` now refers to `pkgs.pgadmin4`. `pgadmin3` has been removed.
 
