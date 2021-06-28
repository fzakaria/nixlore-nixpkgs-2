From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test songpal component
Date: Mon, 28 Jun 2021 21:59:00 +0000
Message-ID: <128561.patch.7a8ca2b1f51d@nixpkgs.nixlore.dev>
In-Reply-To: <128561@nixpkgs.nixlore.dev>
References: <128561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128561/commits/7a8ca2b1f51dd2caa669b871e6d606ae7918f383
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index b7a0fc25abe1..52f0b1fc5ec0 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -665,6 +665,7 @@ in with py.pkgs; buildPythonApplication rec {
     "solaredge"
     "soma"
     "somfy"
+    "songpal"
     "sonos"
     "soundtouch"
     "spaceapi"
