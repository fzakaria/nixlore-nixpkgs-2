From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] nixos/github-runner: adapt tokenFile option description
Date: Thu, 18 Mar 2021 20:01:26 +0000
Message-ID: <116775.patch.9a51add2bb38@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/9a51add2bb38465a0ef9a19bbf735b50814a3450
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that not only a change to the option value will trigger a
reconfiguration but also modifications to the file's content.
---
 nixos/modules/services/continuous-integration/github-runner.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 65fd8a4e72a7..a68e9f087e72 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -37,7 +37,7 @@ in
         The file should contain exactly one line with the token without any newline.
         The token can be used to re-register a runner of the same name but is time-limited.
 
-        Changing this option triggers a new runner registration.
+        Changing this option or the file's content triggers a new runner registration.
       '';
       example = "/run/secrets/github-runner/nixos.token";
     };
