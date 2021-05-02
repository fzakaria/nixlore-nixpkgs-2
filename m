From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] home-assistant: enable tesla component tests
Date: Sun, 02 May 2021 01:28:53 +0000
Message-ID: <121457.patch.e9477befb8ed@nixpkgs.nixlore.dev>
In-Reply-To: <121457@nixpkgs.nixlore.dev>
References: <121457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121457/commits/e9477befb8ed197ae3266d31c623f88f493fd784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 960535b5ec64..c836d85ac9bd 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -389,6 +389,7 @@ in with py.pkgs; buildPythonApplication rec {
     "tasmota"
     "tcp"
     "template"
+    "tesla"
     "threshold"
     "time_date"
     "timer"
