From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/buildkite-agents: set plugins-path
Date: Wed, 19 Oct 2022 04:32:20 +0000
Message-ID: <196696.patch.4236f025e55c@nixpkgs.nixlore.dev>
In-Reply-To: <196696@nixpkgs.nixlore.dev>
References: <196696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196696/commits/4236f025e55c3957f3f24db5f0ea53cc5446dfb6
X-GitHub-Login: rvem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/continuous-integration/buildkite-agents.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 7c8f77580ff6..69bc5065ff1b 100644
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
