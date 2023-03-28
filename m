From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] zabbix60: 6.0.9 -> 6.0.14
Date: Tue, 28 Mar 2023 15:52:07 +0000
Message-ID: <223592.patch.aa7e8209348c@nixpkgs.nixlore.dev>
In-Reply-To: <223592@nixpkgs.nixlore.dev>
References: <223592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223592/commits/aa7e8209348c4d7a79fb105288205a8c9fba0407
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/versions.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index b2c4f0442f86..2676076281ca 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -1,8 +1,8 @@
 generic: {
   v60 = generic {
-    version = "6.0.9";
-    sha256 = "0rzdlmfvyqys166zi94q1c6pbf57b0g1dygb23ixsx083gq1hh01";
-    vendorSha256 = "sha256-W95Z9pIhd5MQJAGn94kiVbQVFkmvjGPWfMx4JyJ2/EU=";
+    version = "6.0.14";
+    sha256 = "sha256-YxrVl12OBxkB/cEvlGR+mV7bTBe6nRi71wLCtZPCzlg=";
+    vendorSha256 = null;
   };
 
   v50 = generic {
