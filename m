From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] home-assistant: enable melcloud tests
Date: Sun, 28 Nov 2021 13:17:28 +0000
Message-ID: <147710.patch.4b3642ae490f@nixpkgs.nixlore.dev>
In-Reply-To: <147710@nixpkgs.nixlore.dev>
References: <147710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147710/commits/4b3642ae490fd2ad202538d71f4421c773efc66b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index b0d206374239..2179f958765e 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -626,6 +626,7 @@ in with py.pkgs; buildPythonApplication rec {
     "mazda"
     "media_player"
     "media_source"
+    "melcloud"
     "meraki"
     "met"
     "met_eireann"
