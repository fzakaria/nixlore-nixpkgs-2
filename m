From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-grafana: 2.4.0 -> 2.8.0
Date: Sun, 13 Dec 2026 10:14:35 +0000
Message-ID: <601774.patch.5a74faefb755@nixpkgs.nixlore.dev>
In-Reply-To: <601774@nixpkgs.nixlore.dev>
References: <601774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601774/commits/5a74faefb7553ede345bd55c851b98303362af72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-grafana/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
index 0b911654bfab..8784b33c4c87 100644
--- a/pkgs/by-name/mc/mcp-grafana/package.nix
+++ b/pkgs/by-name/mc/mcp-grafana/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mcp-grafana";
-  version = "2.4.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "mcp-grafana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tz2BPBTaglVvmcpcVR2mC8mlh/68x6SDQ32K2FvEdKw=";
+    hash = "sha256-vv3cWHE9OdN0Fg/fEXto581ENvAcJF5OtgleRQ4MITk=";
   };
 
-  vendorHash = "sha256-vdEHq742g4IkpIKqRNainCdRop4l60F5qdxQ9JFy1Cw=";
+  vendorHash = "sha256-PMHiKyWWhh+woeLFIGACBZ0VvKkaxkwqtqWf3mC/CkQ=";
 
   subPackages = [ "cmd/mcp-grafana" ];
 
