From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana-image-renderer: cleanup
Date: Tue, 01 Aug 2023 08:56:15 +0000
Message-ID: <246517.patch.7c1e8fdab6b4@nixpkgs.nixlore.dev>
In-Reply-To: <246517@nixpkgs.nixlore.dev>
References: <246517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246517/commits/7c1e8fdab6b4d73517a4e06d6c8a2af9bb7e9038
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana-image-renderer/default.nix        |   19 +-
 .../grafana-image-renderer/yarn.lock          | 4637 ---------------
 .../grafana-image-renderer/yarn.nix           | 5149 -----------------
 3 files changed, 11 insertions(+), 9794 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/grafana-image-renderer/yarn.lock
 delete mode 100644 pkgs/servers/monitoring/grafana-image-renderer/yarn.nix

[nixlore: this patch is 445092 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/grafana-image-renderer/default.nix b/pkgs/servers/monitoring/grafana-image-renderer/default.nix
diff --git a/pkgs/servers/monitoring/grafana-image-renderer/yarn.lock b/pkgs/servers/monitoring/grafana-image-renderer/yarn.lock
diff --git a/pkgs/servers/monitoring/grafana-image-renderer/yarn.nix b/pkgs/servers/monitoring/grafana-image-renderer/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7c1e8fdab6b4d73517a4e06d6c8a2af9bb7e9038.patch
