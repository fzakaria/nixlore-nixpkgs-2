From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana: 8.5.9 -> 8.5.11 (CVE-2022-31176)
Date: Wed, 31 Aug 2022 00:18:25 +0000
Message-ID: <189040.patch.fa939aa785ca@nixpkgs.nixlore.dev>
In-Reply-To: <189040@nixpkgs.nixlore.dev>
References: <189040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189040/commits/fa939aa785cac6e7612c3555fa6e2754bef6367b
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index afd6d23d2617..b62310f04b95 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "grafana";
-  version = "8.5.9";
+  version = "8.5.11";
 
   excludedPackages = [ "alert_webhook_listener" "clean-swagger" "release_publisher" "slow_proxy" "slow_proxy_mac" "macaron" ];
 
@@ -10,15 +10,15 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "grafana";
     repo = "grafana";
-    sha256 = "sha256-omHmWuSXaCyojYVlvn5HOYUaO4K7RB7rEXCF/g0JSv4=";
+    sha256 = "sha256-r/Ry655qUqxN1Hpi5+DQ58XepAxnVy3JaAvvnDau4O0=";
   };
 
   srcStatic = fetchurl {
     url = "https://dl.grafana.com/oss/release/grafana-${version}.linux-amd64.tar.gz";
-    sha256 = "sha256-o3saeI/ZhTBTEB93dBYRyCqEKRRhh++ONekM98NR1Lo=";
+    sha256 = "02v29pkrljjz3ixdy70sw23msgi8g9rc442mj892fs5d2syyrdj3";
   };
 
-  vendorSha256 = "sha256-ZL+A6Sz0uHg7ZzYHmA4EU5ZxfRXBLyKglk135iQT600=";
+  vendorSha256 = "sha256-1RkREaHlsqIgCp0EeDTF7/UjxRKpwgyLsmxfoSK7S6c=";
 
   nativeBuildInputs = [ wire ];
 
