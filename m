From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: mattermost: split and build webapp from source
Date: Fri, 11 Jun 2021 22:00:40 +0000
Message-ID: <126629.patch.364effada32e@nixpkgs.nixlore.dev>
In-Reply-To: <126629@nixpkgs.nixlore.dev>
References: <126629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126629/commits/364effada32e41f04e810af01eca11a7e08f3cd4
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mattermost/default.nix        |    70 +-
 pkgs/servers/mattermost/server/default.nix |    31 +
 pkgs/servers/mattermost/webapp/default.nix |    76 +
 pkgs/servers/mattermost/webapp/yarn.lock   | 16540 ++++++++++++++++++
 pkgs/servers/mattermost/webapp/yarn.nix    | 17133 +++++++++++++++++++
 pkgs/top-level/all-packages.nix            |     3 +
 6 files changed, 33796 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/servers/mattermost/server/default.nix
 create mode 100644 pkgs/servers/mattermost/webapp/default.nix
 create mode 100644 pkgs/servers/mattermost/webapp/yarn.lock
 create mode 100644 pkgs/servers/mattermost/webapp/yarn.nix

[nixlore: this patch is 1422221 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
diff --git a/pkgs/servers/mattermost/server/default.nix b/pkgs/servers/mattermost/server/default.nix
diff --git a/pkgs/servers/mattermost/webapp/default.nix b/pkgs/servers/mattermost/webapp/default.nix
diff --git a/pkgs/servers/mattermost/webapp/yarn.lock b/pkgs/servers/mattermost/webapp/yarn.lock
diff --git a/pkgs/servers/mattermost/webapp/yarn.nix b/pkgs/servers/mattermost/webapp/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/364effada32e41f04e810af01eca11a7e08f3cd4.patch
