From: "Artturi" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add pycurl
Date: Thu, 23 Sep 2021 08:39:12 +0000
Message-ID: <139125.patch.8f5bbfe69781@nixpkgs.nixlore.dev>
In-Reply-To: <139125@nixpkgs.nixlore.dev>
References: <139125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139125/commits/8f5bbfe6978155d8c965cd81efeb36411b8240db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/moonraker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/moonraker/default.nix b/pkgs/servers/moonraker/default.nix
index 8a3a54bc65ae..00d721be2e83 100644
--- a/pkgs/servers/moonraker/default.nix
+++ b/pkgs/servers/moonraker/default.nix
@@ -11,6 +11,7 @@ let
     inotify-simple
     libnacl
     paho-mqtt
+    pycurl
   ]);
 in stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
