From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test izone component
Date: Thu, 24 Jun 2021 16:20:48 +0000
Message-ID: <128024.patch.6ba0fd8d5b76@nixpkgs.nixlore.dev>
In-Reply-To: <128024@nixpkgs.nixlore.dev>
References: <128024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128024/commits/6ba0fd8d5b76a71fdf4e57de21048120e4e03f33
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 99fc258756c7..d13b87ceb2f0 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -486,6 +486,7 @@ in with py.pkgs; buildPythonApplication rec {
     "iqvia"
     "islamic_prayer_times"
     "isy994"
+    "izone"
     "jewish_calendar"
     "kira"
     "kmtronic"
