From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] home-assistant: enable smartthings tests
Date: Sat, 24 Apr 2021 21:37:12 +0000
Message-ID: <120567.patch.5b360f2cbf66@nixpkgs.nixlore.dev>
In-Reply-To: <120567@nixpkgs.nixlore.dev>
References: <120567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120567/commits/5b360f2cbf661364b2649f611e78108be1a8be49
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index f3f3efc8e6bc..14f064e60df8 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -358,6 +358,7 @@ in with py.pkgs; buildPythonApplication rec {
     "sma"
     "sensor"
     "slack"
+    "smartthings"
     "smarttub"
     "smtp"
     "smappee"
