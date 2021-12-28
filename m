From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: add missing ifaddr dependency
Date: Tue, 28 Dec 2021 22:13:06 +0000
Message-ID: <152508.patch.aade615d026c@nixpkgs.nixlore.dev>
In-Reply-To: <152508@nixpkgs.nixlore.dev>
References: <152508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152508/commits/aade615d026cf501ffa5c30132cb753f17390167
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 0bffbaf45e7a..c9e06f151383 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -320,6 +320,7 @@ in with py.pkgs; buildPythonApplication rec {
     ciso8601
     cryptography
     httpx
+    ifaddr
     jinja2
     pip
     pyjwt
