From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jira-cli-go: add anthonyroussel to maintainers
Date: Thu, 25 Aug 2022 20:19:49 +0000
Message-ID: <188320.patch.7961584dc574@nixpkgs.nixlore.dev>
In-Reply-To: <188320@nixpkgs.nixlore.dev>
References: <188320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188320/commits/7961584dc5743ba461abe1c13e8cbed77bab9271
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jira-cli-go/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
index 9a9c74565932..fe5d8cf9ea11 100644
--- a/pkgs/development/tools/jira-cli-go/default.nix
+++ b/pkgs/development/tools/jira-cli-go/default.nix
@@ -42,6 +42,6 @@ buildGoModule rec {
     description = "Feature-rich interactive Jira command line";
     homepage = "https://github.com/ankitpokhrel/jira-cli";
     license = licenses.mit;
-    maintainers = with maintainers; [ bryanasdev000 ];
+    maintainers = with maintainers; [ bryanasdev000 anthonyroussel ];
   };
 }
