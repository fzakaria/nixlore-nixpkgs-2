From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] infuxdb2: add package split to 22.05 release notes.
Date: Sun, 28 Nov 2021 09:44:09 +0000
Message-ID: <147679.patch.7708b9db267f@nixpkgs.nixlore.dev>
In-Reply-To: <147679@nixpkgs.nixlore.dev>
References: <147679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147679/commits/7708b9db267fd95c68b0fee6ff07354a28efe1b1
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2205.section.xml   | 10 ++++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md      |  5 +++++
 2 files changed, 15 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 2dd27649c52c..8897febc2023 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -142,6 +142,16 @@
           using the PyPy interpreter were added.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>influxdb2</literal> package was split into
+          <literal>influxdb2-server</literal> and
+          <literal>influxdb2-cli</literal>, matching the split that took
+          place upstream. A combined <literal>influxdb2</literal>
+          package is still provided in this release for backwards
+          compatibilty, but will be removed at a later date.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 595785e732a4..211c64c02899 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -58,3 +58,8 @@ In addition to numerous new and upgraded packages, this release has the followin
   through the Unix socket `/run/redis-${serverName}/redis.sock`.
 
 - The `writers.writePyPy2`/`writers.writePyPy3` and corresponding `writers.writePyPy2Bin`/`writers.writePyPy3Bin` convenience functions to create executable Python 2/3 scripts using the PyPy interpreter were added.
+
+- The `influxdb2` package was split into `influxdb2-server` and
+  `influxdb2-cli`, matching the split that took place upstream. A
+  combined `influxdb2` package is still provided in this release for
+  backwards compatibilty, but will be removed at a later date.
