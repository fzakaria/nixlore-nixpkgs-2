From: "Matt Layher" <mdlayher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus-keylight-exporter: remove unnecessary goPackagePath
Date: Mon, 08 Jun 2020 14:27:10 +0000
Message-ID: <89810.patch.51da4293f5fb@nixpkgs.nixlore.dev>
In-Reply-To: <89810@nixpkgs.nixlore.dev>
References: <89810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89810/commits/51da4293f5fbcd7766bfc832ebf283b5e288e1b9
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zowoq <59103226+zowoq@users.noreply.github.com>
---
 pkgs/servers/monitoring/prometheus/keylight-exporter.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/keylight-exporter.nix b/pkgs/servers/monitoring/prometheus/keylight-exporter.nix
index b4d716bcdcb8..e1be2a0bddc7 100644
--- a/pkgs/servers/monitoring/prometheus/keylight-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/keylight-exporter.nix
@@ -4,8 +4,6 @@ buildGoModule rec {
   pname = "keylight-exporter";
   version = "0.1.1";
 
-  goPackagePath = "github.com/mdlayher/keylight_exporter";
-
   src = fetchFromGitHub {
     owner = "mdlayher";
     repo = "keylight_exporter";
