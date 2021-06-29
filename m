From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test sonarr component
Date: Tue, 29 Jun 2021 09:51:47 +0000
Message-ID: <128609.patch.4bb462b8f86d@nixpkgs.nixlore.dev>
In-Reply-To: <128609@nixpkgs.nixlore.dev>
References: <128609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128609/commits/4bb462b8f86dd9b7e00aca4b5039812bac3e5540
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 5542f9432953..f4713a76b22f 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -665,6 +665,7 @@ in with py.pkgs; buildPythonApplication rec {
     "solaredge"
     "soma"
     "somfy"
+    "sonarr"
     "songpal"
     "sonos"
     "soundtouch"
