From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] home-assistant: test kraken component
Date: Fri, 25 Jun 2021 18:58:07 +0000
Message-ID: <128132.patch.0d6a4262366a@nixpkgs.nixlore.dev>
In-Reply-To: <128132@nixpkgs.nixlore.dev>
References: <128132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128132/commits/0d6a4262366a10a85d8ea5b93a6a3d2d50d8a4c0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index e00b355f0c32..d78e9558c110 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -495,6 +495,7 @@ in with py.pkgs; buildPythonApplication rec {
     "knx"
     "kodi"
     "konnected"
+    "kraken"
     "kulersky"
     "lastfm"
     "lcn"
