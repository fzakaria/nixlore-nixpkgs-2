From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] calibre-web: don't require singledispatch
Date: Mon, 12 Apr 2021 18:28:53 +0000
Message-ID: <119253.patch.95d4d48e5700@nixpkgs.nixlore.dev>
In-Reply-To: <119253@nixpkgs.nixlore.dev>
References: <119253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119253/commits/95d4d48e570086ba22a961163b9c622011dac287
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which is a Python 2 only package.
---
 pkgs/servers/calibre-web/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
index f24a1f32f884..53db5f7ed0b9 100644
--- a/pkgs/servers/calibre-web/default.nix
+++ b/pkgs/servers/calibre-web/default.nix
@@ -53,7 +53,6 @@ python3.pkgs.buildPythonApplication rec {
     iso-639
     pypdf2
     requests
-    singledispatch
     sqlalchemy
     tornado
     unidecode
