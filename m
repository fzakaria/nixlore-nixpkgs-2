From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/64] nixos/stunnel: improve wording on option description
Date: Thu, 12 May 2022 06:18:29 +0000
Message-ID: <172663.patch.cd7c31a78d2e@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/cd7c31a78d2e0ae39a996ff99cf46e3a669afdfc
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/stunnel.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index 69e6ab06f99e..f3cde1bb657f 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -18,9 +18,9 @@ let
       accept = mkOption {
         type = types.either types.str types.int;
         description = ''
-          On which [host:]port stunnel should listen for incoming TLS connections.
-          Note that unlike other softwares stunnel ipv6 address need no brackets,
-          so to listen on all IPv6 addresses on port 1234 one would use ':::1234'.
+          The [host:]port on which stunnel should listen for incoming TLS connections.
+          Note that stunnel does not need brackets on an IPv6 address, so to listen on
+          all IPv6 addresses on port 1234, use <literal>":::1234"</literal>.
         '';
       };
 
