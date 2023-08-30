From: "jaudiger" <jeremy.audiger@ioterop.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: update helm-s3 package description
Date: Wed, 30 Aug 2023 20:26:20 +0000
Message-ID: <252429.patch.360efecee24c@nixpkgs.nixlore.dev>
In-Reply-To: <252429@nixpkgs.nixlore.dev>
References: <252429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252429/commits/360efecee24c6a781153b0fdff4c5df780880152
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jaudiger <jeremy.audiger@ioterop.com>
---
 pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
index 56491ac681160..9d2159f2c34bc 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
@@ -34,7 +34,7 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    description = "A Helm plugin that shows a diff";
+    description = "A Helm plugin that allows to set up a chart repository using AWS S3";
     homepage = "https://github.com/hypnoglow/helm-s3";
     license = licenses.mit;
     maintainers = with maintainers; [ yurrriq ];
