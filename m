From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: regenerate component-packages
Date: Sat, 03 Oct 2020 14:18:00 +0000
Message-ID: <99479.patch.f24039d9435c@nixpkgs.nixlore.dev>
In-Reply-To: <99479@nixpkgs.nixlore.dev>
References: <99479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99479/commits/f24039d9435c6da9f5c45d10ca1bde55aa7ed871
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7fd6e91e87a1..7a378ee39e56 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -10,7 +10,7 @@
     "acmeda" = ps: with ps; [ ]; # missing inputs: aiopulse
     "actiontec" = ps: with ps; [ ];
     "adguard" = ps: with ps; [ adguardhome ];
-    "ads" = ps: with ps; [ ]; # missing inputs: pyads
+    "ads" = ps: with ps; [ pyads ];
     "aftership" = ps: with ps; [ ]; # missing inputs: pyaftership
     "agent_dvr" = ps: with ps; [ ]; # missing inputs: agent-py
     "air_quality" = ps: with ps; [ ];
