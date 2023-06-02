From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netlify-cli/generate.sh: Update nodejs version
Date: Fri, 02 Jun 2023 15:07:20 +0000
Message-ID: <235606.patch.2da879472c85@nixpkgs.nixlore.dev>
In-Reply-To: <235606@nixpkgs.nixlore.dev>
References: <235606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235606/commits/2da879472c855e1883503c4989a5e9bd2cef1e79
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... to match the version in composition.nix.
---
 pkgs/development/web/netlify-cli/generate.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/netlify-cli/generate.sh b/pkgs/development/web/netlify-cli/generate.sh
index 20264f1b3e24..6377d204a3e3 100755
--- a/pkgs/development/web/netlify-cli/generate.sh
+++ b/pkgs/development/web/netlify-cli/generate.sh
@@ -10,5 +10,5 @@ node2nix \
   --output node-packages.nix \
   --composition composition.nix \
   --node-env node-env.nix \
-  --nodejs-16 \
+  --nodejs-18 \
   ;
