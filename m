From: "Szymon Kliniewski" <NoneTirex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change challenge type possible value from TLS_ALPN-01 to TLS-ALPN-01
Date: Tue, 07 Jun 2022 00:24:59 +0000
Message-ID: <176642.patch.75c330a314bc@nixpkgs.nixlore.dev>
In-Reply-To: <176642@nixpkgs.nixlore.dev>
References: <176642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176642/commits/75c330a314bc23a700d56d7e6bedec857de74a30
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 5b07beadb45f..732f79920cfb 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -286,11 +286,11 @@ in
             '';
           };
           challengeType = mkOption {
-            type = types.enum [ "TLS_ALPN-01" "HTTP-01" ];
+            type = types.enum [ "TLS-ALPN-01" "HTTP-01" ];
             default = "HTTP-01";
             description = ''
               Type of ACME challenge to use, currently supported types:
-              <literal>HTTP-01</literal> or <literal>TLS_ALPN-01</literal>.
+              <literal>HTTP-01</literal> or <literal>TLS-ALPN-01</literal>.
             '';
           };
           httpListen = mkOption {
