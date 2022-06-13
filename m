From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/buildkite-agents: set plugins-path
Date: Mon, 13 Jun 2022 08:22:06 +0000
Message-ID: <177486.patch.a62b2116a454@nixpkgs.nixlore.dev>
In-Reply-To: <177486@nixpkgs.nixlore.dev>
References: <177486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177486/commits/a62b2116a454b426f9790c48b37921c7c87e6cc0
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/continuous-integration/buildkite-agents.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 1872567c9f12..7ab4d5effa3f 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -247,6 +247,7 @@ in
             shell="${cfg.shell}"
             tags="${tagsStr}"
             build-path="${cfg.dataDir}/builds"
+            plugins-path="${cfg.dataDir}/plugins"
             hooks-path="${cfg.hooksPath}"
             ${cfg.extraConfig}
             EOF
