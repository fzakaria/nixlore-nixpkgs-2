From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test isy994 component
Date: Wed, 23 Jun 2021 17:45:07 +0000
Message-ID: <127938.patch.2b38c5eac260@nixpkgs.nixlore.dev>
In-Reply-To: <127938@nixpkgs.nixlore.dev>
References: <127938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127938/commits/2b38c5eac2600c427c9cfbd2f2895b4a351fc13a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3752e2c6d74c..1599eb87ab1a 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -483,6 +483,7 @@ in with py.pkgs; buildPythonApplication rec {
     "ipp"
     "iqvia"
     "islamic_prayer_times"
+    "isy994"
     "jewish_calendar"
     "kira"
     "kmtronic"
