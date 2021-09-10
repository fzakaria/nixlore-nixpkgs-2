From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: add openstack
Date: Fri, 10 Sep 2021 16:21:45 +0000
Message-ID: <137295.patch.81b4ca7fc397@nixpkgs.nixlore.dev>
In-Reply-To: <137295@nixpkgs.nixlore.dev>
References: <137295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137295/commits/81b4ca7fc397af4c93919d88b2388c606b081407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index a86af02d2357..e80e5d53d614 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -178,6 +178,15 @@ with lib.maintainers; {
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
   };
 
+  openstack = {
+    memebers = [
+      angustrau
+      superherointj
+      supersandro2000
+    ];
+    scope = "Maintain the ecosystem around OpenStack";
+  };
+
   pantheon = {
     members = [
       davidak
