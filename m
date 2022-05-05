From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] victoriametrics: add comment about app/vmui/packages/vmui/web/
Date: Thu, 05 May 2022 19:28:30 +0000
Message-ID: <171701.patch.11a1fb28e49c@nixpkgs.nixlore.dev>
In-Reply-To: <171701@nixpkgs.nixlore.dev>
References: <171701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171701/commits/11a1fb28e49cbcd6cd9e14509cdfba070f61a208
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/victoriametrics/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nosql/victoriametrics/default.nix b/pkgs/servers/nosql/victoriametrics/default.nix
index 1f2ec463e8d2..8e676b5022ae 100644
--- a/pkgs/servers/nosql/victoriametrics/default.nix
+++ b/pkgs/servers/nosql/victoriametrics/default.nix
@@ -16,6 +16,8 @@ buildGoModule rec {
   postPatch = ''
     # main module (github.com/VictoriaMetrics/VictoriaMetrics) does not contain package
     # github.com/VictoriaMetrics/VictoriaMetrics/app/vmui/packages/vmui/web
+    #
+    # This appears to be some of test server for development purposes only.
     rm -f app/vmui/packages/vmui/web/{go.mod,main.go}
   '';
 
