From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test hvv_departures component
Date: Wed, 23 Jun 2021 17:11:49 +0000
Message-ID: <127935.patch.4cd0927ea69b@nixpkgs.nixlore.dev>
In-Reply-To: <127935@nixpkgs.nixlore.dev>
References: <127935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127935/commits/4cd0927ea69b09669a2b84764efe948753f8ba24
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3752e2c6d74c..27dab3077377 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -460,6 +460,7 @@ in with py.pkgs; buildPythonApplication rec {
     "huawei_lte"
     "hue"
     "humidifier"
+    "hvv_departures"
     "hyperion"
     "ialarm"
     "iaqualink"
