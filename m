From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] home-assistant: enable nightscout tests
Date: Sat, 20 Nov 2021 23:32:46 +0000
Message-ID: <146820.patch.bfe71e2b9ef4@nixpkgs.nixlore.dev>
In-Reply-To: <146820@nixpkgs.nixlore.dev>
References: <146820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146820/commits/bfe71e2b9ef4348bcf0e4bb9415d41d5b5f9f545
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 1a549b0a7de1..fd9557abb802 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -538,6 +538,7 @@ in with py.pkgs; buildPythonApplication rec {
     "neato"
     "netatmo"
     "nexia"
+    "nightscout"
     "no_ip"
     "notify"
     "notion"
