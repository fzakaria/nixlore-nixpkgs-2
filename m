From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable roon tests
Date: Thu, 27 May 2021 22:10:00 +0000
Message-ID: <124704.patch.d04ee25862c1@nixpkgs.nixlore.dev>
In-Reply-To: <124704@nixpkgs.nixlore.dev>
References: <124704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124704/commits/d04ee25862c1bd5e46ed4808208dc34e97844421
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 0da020cc0f77..a3a4b50bac89 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -521,6 +521,7 @@ in with py.pkgs; buildPythonApplication rec {
     "rmvtransport"
     "roku"
     "roomba"
+    "roon"
     "rss_feed_template"
     "ruckus_unleashed"
     "safe_mode"
