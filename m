From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Fix a deprecated types.string -> types.str
Date: Tue, 07 Jun 2022 10:17:34 +0000
Message-ID: <176691.patch.f13759e21fd9@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/f13759e21fd938b3b7dfd9002e791a0532903ff3
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner/options.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 82517caccc41..9c11b7f9172d 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -152,7 +152,7 @@ with lib;
   };
 
   user = mkOption {
-    type = types.string;
+    type = types.str;
     description = ''
       User under which to run the service. If null, will use a systemd dynamic user.
     '';
