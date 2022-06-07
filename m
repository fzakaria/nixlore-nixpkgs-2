From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Use non-deprecated string type
Date: Tue, 07 Jun 2022 09:24:13 +0000
Message-ID: <176685.patch.9025a3f1d69e@nixpkgs.nixlore.dev>
In-Reply-To: <176685@nixpkgs.nixlore.dev>
References: <176685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176685/commits/9025a3f1d69e3713e0eea15151103e5cc5f0c12b
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner/options.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index 9fce24bdfe76..091dcc411304 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -108,7 +108,7 @@ with lib;
   };
 
   user = mkOption {
-    type = types.string;
+    type = types.str;
     description = ''
       User under which to run the service. If null, will use a systemd dynamic user.
     '';
