From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test huisbaasje component
Date: Wed, 23 Jun 2021 16:58:52 +0000
Message-ID: <127934.patch.6a50f94d2384@nixpkgs.nixlore.dev>
In-Reply-To: <127934@nixpkgs.nixlore.dev>
References: <127934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127934/commits/6a50f94d238403ee8e02b736e607b07a9152b9aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3752e2c6d74c..0a603f856172 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -459,6 +459,7 @@ in with py.pkgs; buildPythonApplication rec {
     "http"
     "huawei_lte"
     "hue"
+    "huisbaasje"
     "humidifier"
     "hyperion"
     "ialarm"
