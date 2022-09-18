From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/grafana: fix markdown docs
Date: Sun, 18 Sep 2022 09:55:18 +0000
Message-ID: <191768.patch.c7cd659710e8@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768/commits/c7cd659710e8e42e00f5e2792522b34396043459
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index c3b0eb005500..bfd688b846bc 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -410,7 +410,7 @@ in {
       connMaxLifetime = mkOption {
         description = lib.mdDoc ''
           Sets the maximum amount of time (in seconds) a connection may be reused.
-          For MySQL this setting should be shorter than the `wait_timeout' variable.
+          For MySQL this setting should be shorter than the `wait_timeout` variable.
         '';
         default = "unlimited";
         example = 14400;
@@ -434,7 +434,7 @@ in {
             description = lib.mdDoc ''
               Grafana datasource configuration in Nix. Can't be used with
               `services.grafana.provision.datasources.path` simultaneously. See
-              <link xlink:href="https://grafana.com/docs/grafana/latest/administration/provisioning/#data-sources"/>
+              <https://grafana.com/docs/grafana/latest/administration/provisioning/#data-sources>
               for supported options.
             '';
             default = null;
@@ -511,7 +511,7 @@ in {
             description = lib.mdDoc ''
               Grafana dashboard configuration in Nix. Can't be used with
               `services.grafana.provision.dashboards.path` simultaneously. See
-              <link xlink:href="https://grafana.com/docs/grafana/latest/administration/provisioning/#dashboards"/>
+              <https://grafana.com/docs/grafana/latest/administration/provisioning/#dashboards>
               for supported options.
             '';
             default = null;
@@ -575,7 +575,7 @@ in {
             description = lib.mdDoc ''
               Grafana rules configuration in Nix. Can't be used with
               `services.grafana.provision.alerting.rules.path` simultaneously. See
-              <link xlink:href="https://grafana.com/docs/grafana/latest/administration/provisioning/#rules"/>
+              <https://grafana.com/docs/grafana/latest/administration/provisioning/#rules>
               for supported options.
             '';
             default = null;
@@ -698,7 +698,7 @@ in {
             description = lib.mdDoc ''
               Grafana contact points configuration in Nix. Can't be used with
               `services.grafana.provision.alerting.contactPoints.path` simultaneously. See
-              <link xlink:href="https://grafana.com/docs/grafana/latest/administration/provisioning/#contact-points"/>
+              <https://grafana.com/docs/grafana/latest/administration/provisioning/#contact-points>
               for supported options.
             '';
             default = null;
@@ -778,7 +778,7 @@ in {
             description = lib.mdDoc ''
               Grafana notification policies configuration in Nix. Can't be used with
               `services.grafana.provision.alerting.policies.path` simultaneously. See
-              <link xlink:href="https://grafana.com/docs/grafana/latest/administration/provisioning/#notification-policies"/>
+              <https://grafana.com/docs/grafana/latest/administration/provisioning/#notification-policies>
               for supported options.
             '';
             default = null;
@@ -847,7 +847,7 @@ in {
             description = lib.mdDoc ''
               Grafana templates configuration in Nix. Can't be used with
               `services.grafana.provision.alerting.templates.path` simultaneously. See
-              <link xlink:href="https://grafana.com/docs/grafana/latest/administration/provisioning/#templates"/>
+              <https://grafana.com/docs/grafana/latest/administration/provisioning/#templates>
               for supported options.
             '';
             default = null;
@@ -928,7 +928,7 @@ in {
             description = lib.mdDoc ''
               Grafana mute timings configuration in Nix. Can't be used with
               `services.grafana.provision.alerting.muteTimings.path` simultaneously. See
-              <link xlink:href="https://grafana.com/docs/grafana/latest/administration/provisioning/#mute-timings"/>
+              <https://grafana.com/docs/grafana/latest/administration/provisioning/#mute-timings>
               for supported options.
             '';
             default = null;
