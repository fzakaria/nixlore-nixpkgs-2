From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable islamic_prayer_times tests
Date: Sat, 15 May 2021 18:49:15 +0000
Message-ID: <123151.patch.468fda7daafe@nixpkgs.nixlore.dev>
In-Reply-To: <123151@nixpkgs.nixlore.dev>
References: <123151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123151/commits/468fda7daafe9b4395e13d08e738c8da07710497
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3a8948f8982a..021e723d9e8d 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -286,6 +286,7 @@ in with py.pkgs; buildPythonApplication rec {
     "intent"
     "intent_script"
     "ipp"
+    "islamic_prayer_times"
     "jewish_calendar"
     "kmtronic"
     "knx"
