From: "tljuniper" <48209000+tljuniper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/manual: Clarify execute exit status
Date: Fri, 08 Apr 2022 08:32:42 +0000
Message-ID: <167838.patch.ed945aeb6e42@nixpkgs.nixlore.dev>
In-Reply-To: <167838@nixpkgs.nixlore.dev>
References: <167838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167838/commits/ed945aeb6e4278a3f1b3f137665ad47b79f525c9
X-GitHub-Login: tljuniper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/doc/manual/development/writing-nixos-tests.section.md   | 2 +-
 .../from_md/development/writing-nixos-tests.section.xml       | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 4a7fdd413978..e5ee1cb01ff1 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -166,7 +166,7 @@ The following methods are available on machine objects:
         command as a whole will fail.
 
     -   For pipelines, the last non-zero exit status will be returned
-        (if there is one, zero will be returned otherwise).
+        (if there is one; otherwise zero will be returned).
 
     -   Dereferencing unset variables fails the command.
 
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index 6a6e2c755edf..7ce3e4cb2906 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -291,8 +291,8 @@ start_all()
             <listitem>
               <para>
                 For pipelines, the last non-zero exit status will be
-                returned (if there is one, zero will be returned
-                otherwise).
+                returned (if there is one; otherwise zero will be
+                returned).
               </para>
             </listitem>
             <listitem>
