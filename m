From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] prometheus-haproxy-exporter: 0.8.0 -> 0.12.0
Date: Tue, 11 May 2021 20:57:32 +0000
Message-ID: <122637.patch.3c6f3ff2ff9f@nixpkgs.nixlore.dev>
In-Reply-To: <122637@nixpkgs.nixlore.dev>
References: <122637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122637/commits/3c6f3ff2ff9fa37ce4d181d766866c186a5711ac
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/haproxy-exporter.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix b/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix
index 6a42297d502a..6af1dbffbc88 100644
--- a/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/haproxy-exporter.nix
@@ -2,16 +2,15 @@
 
 buildGoPackage rec {
   pname = "haproxy_exporter";
-  version = "0.8.0";
-  rev = "v${version}";
+  version = "0.12.0";
 
   goPackagePath = "github.com/prometheus/haproxy_exporter";
 
   src = fetchFromGitHub {
-    inherit rev;
+    rev = "v${version}";
     owner = "prometheus";
     repo = "haproxy_exporter";
-    sha256 = "0gx8pq67w71ch3g3c77xaz39msrd9graizc6d3shwabdjx35yc6q";
+    sha256 = "09aqm2zqimn6w10p1nhnpjcigm299b31xfrq8ma0d7z4v9p2y9dn";
   };
 
   meta = with lib; {
