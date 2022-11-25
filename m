From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-stage-control: use postPatch for linking in package-lock.json
Date: Fri, 25 Nov 2022 21:14:35 +0000
Message-ID: <202914.patch.cfec4c68139f@nixpkgs.nixlore.dev>
In-Reply-To: <202914@nixpkgs.nixlore.dev>
References: <202914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202914/commits/cfec4c68139f1340e2e6fed2de34f97f30f5451c
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/open-stage-control/default.nix      |    10 +-
 .../open-stage-control/package-lock.json      | 18244 +++++++++++++++
 .../package-lock.json.patch                   | 18247 ----------------
 .../audio/open-stage-control/update.sh        |     5 +-
 4 files changed, 18250 insertions(+), 18256 deletions(-)
 create mode 100644 pkgs/applications/audio/open-stage-control/package-lock.json
 delete mode 100644 pkgs/applications/audio/open-stage-control/package-lock.json.patch

[nixlore: this patch is 1568822 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
diff --git a/pkgs/applications/audio/open-stage-control/package-lock.json b/pkgs/applications/audio/open-stage-control/package-lock.json
diff --git a/pkgs/applications/audio/open-stage-control/package-lock.json.patch b/pkgs/applications/audio/open-stage-control/package-lock.json.patch
diff --git a/pkgs/applications/audio/open-stage-control/update.sh b/pkgs/applications/audio/open-stage-control/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/cfec4c68139f1340e2e6fed2de34f97f30f5451c.patch
