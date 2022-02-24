From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] maintainers/teams: create mycroft team
Date: Thu, 24 Feb 2022 00:29:20 +0000
Message-ID: <161596.patch.6aed99454861@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/6aed99454861633ab44d2bbf78435579971fa4ad
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7d12a82d4921..8f5dfeef8938 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -409,6 +409,14 @@ with lib.maintainers; {
     enableFeatureFreezePing = true;
   };
 
+  mycroft = {
+    members = [
+      hexa
+      mic92
+    ];
+    scope = "Maintain the ecosystem around Mycroft, an open source voice assistant.";
+  };
+
   openstack = {
     members = [
       emilytrau
