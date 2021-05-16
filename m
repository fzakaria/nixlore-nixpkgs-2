From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable philips_js tests
Date: Sun, 16 May 2021 00:03:38 +0000
Message-ID: <123181.patch.32aaf7c6f2ab@nixpkgs.nixlore.dev>
In-Reply-To: <123181@nixpkgs.nixlore.dev>
References: <123181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123181/commits/32aaf7c6f2ab244819ef4aa71a96080c8db24235
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 7616dc0ee879..d4237c5e448d 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -333,6 +333,7 @@ in with py.pkgs; buildPythonApplication rec {
     "panel_iframe"
     "persistent_notification"
     "person"
+    "philips_js"
     "plaato"
     "plugwise"
     "prometheus"
