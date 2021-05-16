From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable yandex_transport tests
Date: Sun, 16 May 2021 18:52:43 +0000
Message-ID: <123273.patch.f9f076aab079@nixpkgs.nixlore.dev>
In-Reply-To: <123273@nixpkgs.nixlore.dev>
References: <123273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123273/commits/f9f076aab0793cf3b7b8ca6769d7ee165177c984
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3a8948f8982a..7024f09717ae 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -407,6 +407,7 @@ in with py.pkgs; buildPythonApplication rec {
     "workday"
     "worldclock"
     "xiaomi_miio"
+    "yandex_transport"
     "yeelight"
     "zeroconf"
     "zha"
