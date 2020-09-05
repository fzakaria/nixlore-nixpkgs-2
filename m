From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] teams: add cinnamon team
Date: Sat, 05 Sep 2020 19:25:11 +0000
Message-ID: <97256.patch.4689b34d4f63@nixpkgs.nixlore.dev>
In-Reply-To: <97256@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256/commits/4689b34d4f638b2fb438a1838d5071bbbe3300fb
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d07f602f0da1..9763c78789aa 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -29,6 +29,13 @@ with lib.maintainers; {
     scope = "Maintain ACME-related packages and modules.";
   };
 
+  cinnamon = {
+    members = [
+      mkg20001
+    ];
+    scope = "Maintain Cinnamon desktop environment and applications made by the LinuxMint team.";
+  };
+
   freedesktop = {
     members = [ jtojnar worldofpeace ];
     scope = "Maintain Freedesktop.org packages for graphical desktop.";
