From: "Akshat Agarwal" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] cilium-cli: 0.8.6 -> 0.9.0
Date: Fri, 10 Sep 2021 16:34:15 +0000
Message-ID: <137297.patch.60ac8a804ffb@nixpkgs.nixlore.dev>
In-Reply-To: <137297@nixpkgs.nixlore.dev>
References: <137297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137297/commits/60ac8a804ffbef131bbbabef41d4ab2efbaa701d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/cilium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/cilium/default.nix b/pkgs/applications/networking/cluster/cilium/default.nix
index 1ee8f31ed890..5984710d8c29 100644
--- a/pkgs/applications/networking/cluster/cilium/default.nix
+++ b/pkgs/applications/networking/cluster/cilium/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "cilium-cli";
-  version = "0.8.6";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = pname;
     rev = "v${version}";
-    sha256 = "07p62zifycw7gnwkd3230jsjns80k2q9fbj8drzp84s9cp7ddpa9";
+    sha256 = "05qc1fcf4ahl1zvxv92mq3awiy5b1rq6r9l896b4hkp0m5lx9m3c";
   };
 
   vendorSha256 = null;
