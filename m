From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iio-sensor-proxy: document in 21.11 release notes
Date: Thu, 22 Jul 2021 14:47:45 +0000
Message-ID: <131094.patch.d97b038ded00@nixpkgs.nixlore.dev>
In-Reply-To: <131094@nixpkgs.nixlore.dev>
References: <131094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131094/commits/d97b038ded001e377e1857b42bc85d379749ace3
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2111.section.xml  | 8 ++++++++
 nixos/doc/manual/release-notes/rl-2111.section.md         | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index ae9f97c139b4..bb16c8f0c4fa 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -60,6 +60,14 @@
           <link xlink:href="options.html#opt-services.geoipupdate.enable">services.geoipupdate</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://gitlab.freedesktop.org/hadess/iio-sensor-proxy/">iio-sensor-proxy</link>,
+          proxies sensor devices (accelerometers, light sensors,
+          compass) to applications through D-Bus. Available as
+          <link xlink:href="options.html#opt-services.iio-sensor-proxy.enable">services.iio-sensor-proxy</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://www.isc.org/kea/">Kea</link>, ISCs
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 172fe9bbcadc..7e131cff5d41 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -20,6 +20,8 @@ pt-services.clipcat.enable).
 
 - [geoipupdate](https://github.com/maxmind/geoipupdate), a GeoIP database updater from MaxMind. Available as [services.geoipupdate](options.html#opt-services.geoipupdate.enable).
 
+- [iio-sensor-proxy](https://gitlab.freedesktop.org/hadess/iio-sensor-proxy/), proxies sensor devices (accelerometers, light sensors, compass) to applications through D-Bus. Available as [services.iio-sensor-proxy](options.html#opt-services.iio-sensor-proxy.enable).
+
 - [Kea](https://www.isc.org/kea/), ISCs 2nd generation DHCP and DDNS server suite. Available at [services.kea](options.html#opt-services.kea).
 
 - [sourcehut](https://sr.ht), a collection of tools useful for software development. Available as [services.sourcehut](options.html#opt-services.sourcehut.enable).
