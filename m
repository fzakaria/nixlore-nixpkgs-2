From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test huawei_lte component
Date: Wed, 23 Jun 2021 14:57:42 +0000
Message-ID: <127923.patch.20560b05d87b@nixpkgs.nixlore.dev>
In-Reply-To: <127923@nixpkgs.nixlore.dev>
References: <127923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127923/commits/20560b05d87b41d0097dbaa14d7722b351fd8eeb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 5bf5a5d9eb96..149aa79b7f82 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -454,6 +454,7 @@ in with py.pkgs; buildPythonApplication rec {
     "homematicip_cloud"
     "html5"
     "http"
+    "huawei_lte"
     "hue"
     "humidifier"
     "hyperion"
