From: "Matthew Wraith" <matt@bitnomial.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.@withgraphite/graphite-cli: init at 0.20.10
Date: Sun, 18 Sep 2022 09:17:58 +0000
Message-ID: <191765.patch.5234a266ac40@nixpkgs.nixlore.dev>
In-Reply-To: <191765@nixpkgs.nixlore.dev>
References: <191765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191765/commits/5234a266ac40da7063503fb3c509fb8706200421
X-GitHub-Login: wraithm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding graphite (https://graphite.dev/) cli tool:

https://www.npmjs.com/package/@withgraphite/graphite-cli

This node package provides the 'gt' binary, which interacts with the
graphite system for stacked github PRs.

From their README (https://github.com/withgraphite/graphite-cli):

Graphite is a fast, simple code review platform designed for engineers
who want to write and review smaller pull requests, stay unblocked, and
ship faster.
---
 .../node-packages/main-programs.nix           |    1 +
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 4012 +++++++++--------
 pkgs/development/node-packages/overrides.nix  |    4 +
 4 files changed, 2086 insertions(+), 1932 deletions(-)

[nixlore: this patch is 412048 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5234a266ac40da7063503fb3c509fb8706200421.patch
