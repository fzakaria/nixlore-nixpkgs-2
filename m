From: "mutantmell" <malaguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wireguard fix typos in documentation
Date: Sun, 05 Mar 2023 02:02:09 +0000
Message-ID: <219618.patch.4bd0d3528756@nixpkgs.nixlore.dev>
In-Reply-To: <219618@nixpkgs.nixlore.dev>
References: <219618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219618/commits/4bd0d35287564f8d8a2116c97e1b34116b8ba497
X-GitHub-Login: mutantmell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 56fb02469e8e..37325b40d79e 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -223,7 +223,7 @@ let
         type = with types; nullOr str;
         description = lib.mdDoc ''
           Endpoint IP or hostname of the peer, followed by a colon,
-          and then a port number of the peer. Mutually excludive with
+          and then a port number of the peer. Mutually exclusive with
           "endpointFile".
 
           Warning for endpoints with changing IPs:
@@ -244,7 +244,7 @@ let
         example = "/run/secrets/peer.address";
         type = with types; nullOr str;
         description = lib.mdDoc ''
-          File Containing the endpoint IP or hostname of the peer,
+          File containing the endpoint IP or hostname of the peer,
           followed by a colon, and then a port number of the peer. Mutally exclusive
           with "endpoint".
 
