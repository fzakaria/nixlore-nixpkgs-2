From: "Ari Lotter" <arilotter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/asphyxia-core: add to release notes
Date: Thu, 17 Nov 2022 02:06:50 +0000
Message-ID: <201579.patch.44ffc5c3eec4@nixpkgs.nixlore.dev>
In-Reply-To: <201579@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579/commits/44ffc5c3eec4fb1ef8c70c20a1da0c42f1dd6978
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2211.section.xml  | 8 ++++++++
 nixos/doc/manual/release-notes/rl-2211.section.md         | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 1c5af094f446..d97946a75819 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -427,6 +427,14 @@
           <link linkend="opt-services.tempo.enable">services.tempo</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://asphyxia-core.github.io/">Asphyxia
+          CORE</link>, an e-amuse emulator for Konami rhythm games.
+          Available as
+          <link linkend="opt-services.asphyxia-core.enable">services.asphyxia-core</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://www.ausweisapp.bund.de/">AusweisApp2</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 0fdd9277a8c5..4430b2964f15 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -142,6 +142,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [Grafana Tempo](https://www.grafana.com/oss/tempo/), a distributed tracing store. Available as [services.tempo](#opt-services.tempo.enable).
 
+- [Asphyxia CORE](https://asphyxia-core.github.io/), an e-amuse emulator for Konami rhythm games. Available as [services.asphyxia-core](#opt-services.asphyxia-core.enable).
+
 - [AusweisApp2](https://www.ausweisapp.bund.de/), the authentication software for the German ID card. Available as [programs.ausweisapp](#opt-programs.ausweisapp.enable).
 
 - [Patroni](https://github.com/zalando/patroni), a template for PostgreSQL HA with ZooKeeper, etcd or Consul.
