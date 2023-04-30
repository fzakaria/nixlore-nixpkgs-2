From: =?utf-8?q?Yonghan_Ching_=E5=BA=84=E5=8B=87=E7=BF=B0?= <yonghan@y525.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update dnsmasq.nix
Date: Sun, 30 Apr 2023 02:45:31 +0000
Message-ID: <229038.patch.5e8c079ec4b2@nixpkgs.nixlore.dev>
In-Reply-To: <229038@nixpkgs.nixlore.dev>
References: <229038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229038/commits/5e8c079ec4b2ade76edf65ad0101600a7fbdcd2e
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnsmasq.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index cfc37b74b9a9..89f8230e3691 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -112,7 +112,7 @@ in
           touch ${stateDir}/dnsmasq.leases
           chown -R dnsmasq ${stateDir}
           touch /etc/dnsmasq-{conf,resolv}.conf
-          dnsmasq --test
+          ${dnsmasq} --test
         '';
         serviceConfig = {
           Type = "dbus";
