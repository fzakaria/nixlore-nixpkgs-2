From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 23.3.2.37 -> 23.3.3.52
Date: Tue, 13 Jun 2023 11:50:36 +0000
Message-ID: <237550.patch.be12b178eb79@nixpkgs.nixlore.dev>
In-Reply-To: <237550@nixpkgs.nixlore.dev>
References: <237550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237550/commits/be12b178eb7926d3d9e055da3775f30a10187eb1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbf66dd4b489b0a2adb36b6c98858ab86b227426)
---
 pkgs/servers/clickhouse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index 758acecc93ec..92955d9d8e91 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation rec {
   pname = "clickhouse";
-  version = "23.3.2.37";
+  version = "23.3.3.52";
 
   src = fetchFromGitHub rec {
     owner = "ClickHouse";
     repo = "ClickHouse";
     rev = "v${version}-lts";
     fetchSubmodules = true;
-    hash = "sha256-G/5KZ4vd9w5g0yB6bzyM8VX3l32Di+a6Ll87NK3GOrg=";
+    hash = "sha256-yeoL3HA1wRDg2+t3FtrM4wBtuu94Lpe4xxGxc09duQI=";
     name = "clickhouse-${rev}.tar.gz";
     postFetch = ''
       # compress to not exceed the 4GB output limit
