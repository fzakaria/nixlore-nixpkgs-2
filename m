From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: add jupyter team
Date: Sat, 29 Jul 2023 10:28:28 +0000
Message-ID: <246025.patch.8e7efbd50eb9@nixpkgs.nixlore.dev>
In-Reply-To: <246025@nixpkgs.nixlore.dev>
References: <246025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246025/commits/8e7efbd50eb90db81fab9b0033f190a89899bc8c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index c0b8e88727fc..f541d01a684b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -411,6 +411,14 @@ with lib.maintainers; {
     shortName = "Jitsi";
   };
 
+  jupyter = {
+    members = [
+      natsukium
+    ];
+    scope = "Maintain Jupyter and related packages.";
+    shortName = "Jupyter";
+  };
+
   kubernetes = {
     members = [
       johanot
