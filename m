From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: enable sonos componentTest
Date: Tue, 30 Mar 2021 08:53:29 +0000
Message-ID: <118027.patch.ca8ff0b83412@nixpkgs.nixlore.dev>
In-Reply-To: <118027@nixpkgs.nixlore.dev>
References: <118027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118027/commits/ca8ff0b83412ac617033e978ba89858066c00e2a
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 6260906e0c25..e667378af5b3 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -299,6 +299,7 @@ in with py.pkgs; buildPythonApplication rec {
     "smarttub"
     "smtp"
     "solaredge"
+    "sonos"
     "sql"
     "ssdp"
     "stream"
