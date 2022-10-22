From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.@zwave-js/server: init at 1.24.0
Date: Sat, 22 Oct 2022 01:08:39 +0000
Message-ID: <197149.patch.182338a9fd6b@nixpkgs.nixlore.dev>
In-Reply-To: <197149@nixpkgs.nixlore.dev>
References: <197149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197149/commits/182338a9fd6b99b802fd89faf41888a043a2bf20
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zwave-server` is the corrently-recommended ZWave integration for
Home Assistant: https://www.home-assistant.io/integrations/zwave_js/

Homepage: https://github.com/zwave-js/zwave-js-server
Release notes: https://github.com/zwave-js/zwave-js-server/releases/tag/1.24.0
---
 .../node-packages/main-programs.nix           |    1 +
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 8547 +++++++++--------
 3 files changed, 4559 insertions(+), 3990 deletions(-)

[nixlore: this patch is 814038 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/182338a9fd6b99b802fd89faf41888a043a2bf20.patch
