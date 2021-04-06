From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: enable cast tests
Date: Tue, 06 Apr 2021 07:55:10 +0000
Message-ID: <118648.patch.8030a8f45685@nixpkgs.nixlore.dev>
In-Reply-To: <118648@nixpkgs.nixlore.dev>
References: <118648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118648/commits/8030a8f456850cc2d1a2b6120a76d3c6d2949fa9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index c57ce7747248..11ce6ebb8ce7 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -188,6 +188,7 @@ in with py.pkgs; buildPythonApplication rec {
     "caldav"
     "calendar"
     "camera"
+    "cast"
     "climate"
     "cloud"
     "command_line"
