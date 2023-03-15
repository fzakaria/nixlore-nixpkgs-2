From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/matrix-synapse: fix option description of `extras` option
Date: Wed, 15 Mar 2023 12:52:22 +0000
Message-ID: <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
In-Reply-To: <221318@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318/commits/d2facca5c0c776bef2e142e129df90355ec80a27
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Benjamin Saunders <ben.e.saunders@gmail.com>
---
 nixos/modules/services/matrix/synapse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index 75c28d13a018..ef69a8adebb0 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -208,7 +208,7 @@ in {
         '';
         description = lib.mdDoc ''
           Explicitly install extras provided by matrix-synapse. Most
-          will reconfigure some additional configuration.
+          will require some additional configuration.
 
           Extras will automatically be enabled, when the relevant
           configuration sections are present.
