From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixos/nomad: add documentation calling out the ability to use directories
Date: Mon, 18 Jan 2021 13:42:39 +0000
Message-ID: <109761.patch.f20c0fdb2f7d@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/f20c0fdb2f7d977cf07285e6f7f8681bf810eea3
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nomad.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index 3f40cb2ab6fa..bef4eaf87157 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -53,10 +53,10 @@ in
         type = types.listOf types.path;
         default = [];
         description = ''
-          Additional settings files used to configure nomad.
+          Additional settings paths used to configure nomad. These can be files or directories.
         '';
         example = literalExample ''
-          [ "/etc/nomad-mutable.json" "/run/keys/nomad-with-secrets.json" ]
+          [ "/etc/nomad-mutable.json" "/run/keys/nomad-with-secrets.json" "/etc/nomad/config.d" ]
         '';
       };
 
