From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/dae: add example link
Date: Sat, 02 Sep 2023 17:04:04 +0000
Message-ID: <252978.patch.ec0755d5f74a@nixpkgs.nixlore.dev>
In-Reply-To: <252978@nixpkgs.nixlore.dev>
References: <252978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252978/commits/ec0755d5f74a274d204d1b2fc5cdb95a4667efb9
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mathias Zhang <me@zzzsy.top>
---
 nixos/modules/services/networking/dae.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index ee0ca25d34eb6..42ed3c7f8d4aa 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -86,11 +86,13 @@ in
         '';
         description = mdDoc ''
           Config text for dae.
+
+          See <https://github.com/daeuniverse/dae/blob/main/example.dae>.
         '';
       };
 
       disableTxChecksumIpGeneric =
-        mkEnableOption (mdDoc "See https://github.com/daeuniverse/dae/issues/43");
+        mkEnableOption (mdDoc "See <https://github.com/daeuniverse/dae/issues/43>");
 
     };
   };
