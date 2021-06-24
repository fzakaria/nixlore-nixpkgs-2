From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test keenetic_ndms2 component
Date: Thu, 24 Jun 2021 09:20:06 +0000
Message-ID: <127999.patch.47763e0bc3a2@nixpkgs.nixlore.dev>
In-Reply-To: <127999@nixpkgs.nixlore.dev>
References: <127999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127999/commits/47763e0bc3a21b9e4bc09538978d1731edfc2c2d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3091358bde5b..2eae0319ad05 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -488,6 +488,7 @@ in with py.pkgs; buildPythonApplication rec {
     "islamic_prayer_times"
     "isy994"
     "jewish_calendar"
+    "keenetic_ndms2"
     "kira"
     "kmtronic"
     "knx"
