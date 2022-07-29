From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-hunter: trim unnecessary dependency
Date: Fri, 29 Jul 2022 07:51:12 +0000
Message-ID: <183602.patch.8c4c8a390ad7@nixpkgs.nixlore.dev>
In-Reply-To: <183602@nixpkgs.nixlore.dev>
References: <183602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183602/commits/8c4c8a390ad74153705174f41eb6e5d9acef46b0
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/kube-hunter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/kube-hunter/default.nix b/pkgs/tools/security/kube-hunter/default.nix
index d9ef1f382521..e082b3d217e8 100644
--- a/pkgs/tools/security/kube-hunter/default.nix
+++ b/pkgs/tools/security/kube-hunter/default.nix
@@ -21,7 +21,6 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python3.pkgs; [
     netaddr
     netifaces
-    scapy
     requests
     prettytable
     urllib3
