From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-web: switch nodejs-12_x to nodejs-14_x
Date: Tue, 05 Apr 2022 07:03:02 +0000
Message-ID: <167290.patch.8ece92480755@nixpkgs.nixlore.dev>
In-Reply-To: <167290@nixpkgs.nixlore.dev>
References: <167290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167290/commits/8ece92480755ab3d372290522b95502633863007
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/node-composition.nix |    2 +-
 pkgs/servers/jellyfin/node-deps.nix        | 3137 ++++++++++----------
 pkgs/servers/jellyfin/web-update.sh        |    2 +-
 3 files changed, 1639 insertions(+), 1502 deletions(-)

[nixlore: this patch is 282230 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/jellyfin/node-composition.nix b/pkgs/servers/jellyfin/node-composition.nix
diff --git a/pkgs/servers/jellyfin/node-deps.nix b/pkgs/servers/jellyfin/node-deps.nix
diff --git a/pkgs/servers/jellyfin/web-update.sh b/pkgs/servers/jellyfin/web-update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/8ece92480755ab3d372290522b95502633863007.patch
