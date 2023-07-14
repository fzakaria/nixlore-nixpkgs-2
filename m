From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] temporal-cli: Improve description and homepage
Date: Fri, 14 Jul 2023 17:13:37 +0000
Message-ID: <243518.patch.63f3a045d1b7@nixpkgs.nixlore.dev>
In-Reply-To: <243518@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518/commits/63f3a045d1b7162c9632b009f5586b35419553cf
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From GitHub project “about” https://github.com/temporalio/cli
---
 pkgs/applications/networking/cluster/temporal-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
index 6d30171e1e08..6d9bff81e58b 100644
--- a/pkgs/applications/networking/cluster/temporal-cli/default.nix
+++ b/pkgs/applications/networking/cluster/temporal-cli/default.nix
@@ -93,8 +93,8 @@ symlinkJoin rec {
   passthru = { inherit tctl tctl-next; };
 
   meta = with lib; {
-    description = "Temporal CLI";
-    homepage = "https://temporal.io";
+    description = "Command-line interface for running Temporal Server and interacting with Workflows, Activities, Namespaces, and other parts of Temporal";
+    homepage = "https://docs.temporal.io/cli";
     license = licenses.mit;
     maintainers = with maintainers; [ aaronjheng ];
     mainProgram = "temporal";
