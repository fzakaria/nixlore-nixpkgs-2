From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers/teams: add zig team
Date: Thu, 10 Aug 2023 01:37:09 +0000
Message-ID: <248252.patch.a8b91a52e5f3@nixpkgs.nixlore.dev>
In-Reply-To: <248252@nixpkgs.nixlore.dev>
References: <248252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248252/commits/a8b91a52e5f32ee5c104522025d103a9d1ba58f8
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 975a1e2c42c9..831ed3ffeb19 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -891,4 +891,14 @@ with lib.maintainers; {
     shortName = "Xfce";
     enableFeatureFreezePing = true;
   };
+
+  zig = {
+    members = [
+      AndersonTorres
+      figsoda
+    ];
+    scope = "Maintain the Zig compiler toolchain and nixpkgs integration.";
+    shortName = "Zig";
+    enableFeatureFreezePing = true;
+  };
 }
