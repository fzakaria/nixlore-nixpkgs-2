From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/team-list: Extend `enableFeatureFreezePing` documentation
Date: Mon, 03 Oct 2022 02:01:11 +0000
Message-ID: <194151.patch.e08918e91dd6@nixpkgs.nixlore.dev>
In-Reply-To: <194151@nixpkgs.nixlore.dev>
References: <194151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194151/commits/e08918e91dd646e24001dd59fa7999bf39d25981
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d207dc9bc7bc..9c855b92499f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -15,6 +15,8 @@
   - `scope` describes the scope of the group.
   - `shortName` short human-readable name
   - `enableFeatureFreezePing` will ping this team during the Feature Freeze announcements on releases
+    - There is limited mention capacity in a single post, so this should be reserved for critical components
+      or larger ecosystems within nixpkgs.
   - `githubTeams` will ping specified GitHub teams as well
 
   More fields may be added in the future.
