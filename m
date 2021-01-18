From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixos/nomad: remove documentation about restarts
Date: Mon, 18 Jan 2021 13:42:38 +0000
Message-ID: <109761.patch.18262fefe28f@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/18262fefe28ffb66d91110f3ae21828ed7af08a3
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nomad.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index f65194866ae6..3f40cb2ab6fa 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -53,8 +53,7 @@ in
         type = types.listOf types.path;
         default = [];
         description = ''
-          Additional settings files used to configure nomad. These files
-          will be watched for changes.
+          Additional settings files used to configure nomad.
         '';
         example = literalExample ''
           [ "/etc/nomad-mutable.json" "/run/keys/nomad-with-secrets.json" ]
