From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] rippled: mark as insecure
Date: Sat, 27 Nov 2021 02:38:35 +0000
Message-ID: <147559.patch.223ecb9e8fe0@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559/commits/223ecb9e8fe0dfdb4787f7cdfe77de993c2da90b
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ebd98fe8c115f671826b5684a8ce456b522de72)
---
 pkgs/servers/rippled/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/rippled/default.nix b/pkgs/servers/rippled/default.nix
index d781f92d45e9..9747e3475842 100644
--- a/pkgs/servers/rippled/default.nix
+++ b/pkgs/servers/rippled/default.nix
@@ -163,5 +163,6 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [ offline RaghavSood ];
     license = licenses.isc;
     platforms = [ "x86_64-linux" ];
+    knownVulnerabilities = [ "CVE-2022-29077" ];
   };
 }
