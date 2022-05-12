From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/64] nixos/3proxy: fix misspellings and grammar
Date: Thu, 12 May 2022 06:18:18 +0000
Message-ID: <172663.patch.6828e39d945e@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/6828e39d945e91a7d03c49d3486868c59162dd0c
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/3proxy.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
index 326a8671fcca..e7e06560d313 100644
--- a/nixos/modules/services/networking/3proxy.nix
+++ b/nixos/modules/services/networking/3proxy.nix
@@ -189,9 +189,10 @@ in {
                   example = [ "127.0.0.1" "192.168.1.0/24" ];
                   description = ''
                     List of target IP ranges, use empty list for any.
-                    May also contain host names instead of addresses.
-                    It's possible to use wildmask in the begginning and in the the end of hostname, e.g. *badsite.com or *badcontent*.
-                    Hostname is only checked if hostname presents in request.
+                    May also contain hostnames instead of IP addresses or ranges.
+                    It is possible to use a wildcard at the beginning or end of the hostname,
+                    e.g. <literal>"*badsite.com"</literal> or <literal>"*badcontent*"</literal>.
+                    The hostname is checked only when a hostname is present in the request.
                   '';
                 };
                 targetPorts = mkOption {
