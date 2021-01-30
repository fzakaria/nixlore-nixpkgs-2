From: "Robbert Gurdeep Singh" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] matrix-appservice-slack: Add beardhatcode as maintainer
Date: Sat, 30 Jan 2021 19:52:34 +0000
Message-ID: <111346.patch.8e4131e592c1@nixpkgs.nixlore.dev>
In-Reply-To: <111346@nixpkgs.nixlore.dev>
References: <111346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111346/commits/8e4131e592c1c25905d3f0babb3c456f2ca68dac
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Robbert Gurdeep Singh <git@beardhatcode.be>
---
 pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
index 808fbb76105c..62a732461546 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
@@ -24,7 +24,7 @@ nodePackages.package.override {
 
   meta = with lib; {
     description = "A Matrix <--> Slack bridge";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ beardhatcode ];
     license = licenses.asl20;
   };
 }
