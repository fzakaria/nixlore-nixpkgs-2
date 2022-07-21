From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] home-assistant: relax PyJWT constraint
Date: Thu, 21 Jul 2022 16:29:37 +0000
Message-ID: <182354.patch.22f774e61f9f@nixpkgs.nixlore.dev>
In-Reply-To: <182354@nixpkgs.nixlore.dev>
References: <182354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182354/commits/22f774e61f9f7eb226dbb2ad97adacb96161e4b5
X-GitHub-Login: IzumiRaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index b23b9bc32520..e036dbc7f17e 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -219,6 +219,7 @@ in python.pkgs.buildPythonApplication rec {
       "httpx"
       "jinja2"
       "pip"
+      "PyJWT"
       "requests"
       "yarl"
     ];
