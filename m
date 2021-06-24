From: =?utf-8?q?=E8=9B=87=E5=B4=A9=E4=B9=83=E9=9F=B3?= <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.8.7 -> 1.8.8
Date: Thu, 24 Jun 2021 11:33:19 +0000
Message-ID: <128009.patch.3e5b5ef7e629@nixpkgs.nixlore.dev>
In-Reply-To: <128009@nixpkgs.nixlore.dev>
References: <128009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128009/commits/3e5b5ef7e629e5f48e5777a858f3ee4392084ef2
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index cc80acd42265..fe7e68566a8d 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "tailscale";
-  version = "1.8.7";
+  version = "1.8.8";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    sha256 = "0mw0sizy30slgyd06syd9sqx22dxd08ncqx7srcinj1g7hxylm5z";
+    sha256 = "00pd4hm8gj200xagc33a73kdbwykwj4nhi596lybji0k231wylz5";
   };
 
   nativeBuildInputs = [ makeWrapper ];
