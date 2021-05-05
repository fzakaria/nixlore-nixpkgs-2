From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add pantheon team
Date: Wed, 05 May 2021 19:52:00 +0000
Message-ID: <121829.patch.99172dc3d0ca@nixpkgs.nixlore.dev>
In-Reply-To: <121829@nixpkgs.nixlore.dev>
References: <121829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121829/commits/99172dc3d0ca0c2d3ab8c271c78b2f793380374f
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ff7d9eb3fb42..385f16ce1ece 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -167,6 +167,14 @@ with lib.maintainers; {
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
   };
 
+  pantheon = {
+    members = [
+      davidak
+      bobby285271
+    ];
+    scope = "Maintain Pantheon desktop environment and platform.";
+  };
+
   php = {
     members = [
       aanderse
