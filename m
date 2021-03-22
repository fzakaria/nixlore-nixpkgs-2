From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: enable sma tests
Date: Mon, 22 Mar 2021 23:58:14 +0000
Message-ID: <117300.patch.8bc8a51c0469@nixpkgs.nixlore.dev>
In-Reply-To: <117300@nixpkgs.nixlore.dev>
References: <117300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117300/commits/8bc8a51c0469ec0beaf8d8e24ea2533381fb4492
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 5ec7155d185a..aba019a3f0b2 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -293,6 +293,7 @@ in with py.pkgs; buildPythonApplication rec {
     "shopping_list"
     "simplisafe"
     "simulated"
+    "sma"
     "sensor"
     "smarttub"
     "smtp"
