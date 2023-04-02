From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] team-list: add cuda team
Date: Sun, 02 Apr 2023 12:07:49 +0000
Message-ID: <224358.patch.80b00d8db6f5@nixpkgs.nixlore.dev>
In-Reply-To: <224358@nixpkgs.nixlore.dev>
References: <224358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224358/commits/80b00d8db6f5b9854d82456be26b14d886c4dfa7
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 55d6fa72ec9c..366fe8285f10 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -149,6 +149,15 @@ with lib.maintainers; {
     enableFeatureFreezePing = true;
   };
 
+  cuda = {
+    members = [
+      SomeoneSerge
+    ];
+    scope = "Maintain CUDA-enabled packages";
+    shortName = "Cuda";
+    githubTeams = [ "cuda-maintainers" ];
+  };
+
   darwin = {
     members = [
       toonn
