From: "Andrew Chambers" <ac@acha.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collectd: Add more plugins to the disable list.
Date: Fri, 20 Aug 2021 08:05:48 +0000
Message-ID: <134927.patch.ea3d8cfe33c1@nixpkgs.nixlore.dev>
In-Reply-To: <134927@nixpkgs.nixlore.dev>
References: <134927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134927/commits/ea3d8cfe33c10839ad903c109d0b0878d99a83f4
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/collectd/plugins.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
index dd578cd6393b..01d296ce055b 100644
--- a/pkgs/tools/system/collectd/plugins.nix
+++ b/pkgs/tools/system/collectd/plugins.nix
@@ -69,10 +69,12 @@ let
     bind = {
       buildInputs = [ curl libxml2 ];
     };
+    buddyinfo = {};
     ceph = {
       buildInputs = [ yajl ];
     };
     cgroups = {};
+    check_uptime = {};
     chrony = {};
     conntrack = {};
     contextswitch = {};
@@ -118,6 +120,7 @@ let
     grpc = {};
     hddtemp = {};
     hugepages = {};
+    infiniband = {};
     intel_pmu = {};
     intel_rdt = {};
     interface = {};
@@ -137,6 +140,7 @@ let
     };
     load = {};
     logfile = {};
+    logparser = {};
     log_logstash = {
       buildInputs = [ yajl ];
     };
@@ -154,6 +158,7 @@ let
     mbmon = {};
     mcelog = {};
     md = {};
+    mdevents = {};
     memcachec = {
       buildInputs = [ libmemcached cyrus_sasl ];
     };
@@ -206,6 +211,7 @@ let
     ovs_stats = {
       buildInputs = [ yajl ];
     };
+    pcie_errors = {};
     perl = {
       buildInputs = [ perl ];
     };
@@ -271,6 +277,7 @@ let
     threshold = {};
     tokyotyrant = {};
     turbostat = {};
+    ubi = {};
     unixsock = {};
     uptime = {};
     users = {};
@@ -293,6 +300,8 @@ let
     write_http = {
       buildInputs = [ curl yajl ];
     };
+    write_influx = {};
+    write_influxdb_udp = {};
     write_kafka = {
       buildInputs = [ yajl rdkafka ];
     };
@@ -312,6 +321,7 @@ let
       buildInputs = [ protobufc riemann_c_client ];
     };
     write_sensu = {};
+    write_syslog = {};
     write_tsdb = {};
     xencpu = {};
     xmms = {};
