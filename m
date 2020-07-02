From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 13.0.6-ee -> 13.1.2-ee
Date: Thu, 02 Jul 2020 15:27:20 +0000
Message-ID: <92057.patch.68f9b77d6f74@nixpkgs.nixlore.dev>
In-Reply-To: <92057@nixpkgs.nixlore.dev>
References: <92057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92057/commits/68f9b77d6f74a7080f45257678feda0f96cb0ded
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitlab/data.json       |   12 +-
 .../gitlab/gitaly/default.nix                 |    4 +-
 .../gitlab/gitlab-shell/default.nix           |    4 +-
 .../gitlab/gitlab-shell/deps.nix              | 1568 ++++++++++--
 .../gitlab/gitlab-workhorse/default.nix       |    4 +-
 .../gitlab/gitlab-workhorse/deps.nix          |  583 ++++-
 .../version-management/gitlab/rubyEnv/Gemfile |   25 +-
 .../gitlab/rubyEnv/Gemfile.lock               |  207 +-
 .../gitlab/rubyEnv/gemset.nix                 |  167 +-
 .../version-management/gitlab/yarnPkgs.nix    | 2168 ++++++++++-------
 10 files changed, 3387 insertions(+), 1355 deletions(-)

[nixlore: this patch is 281819 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/deps.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/deps.nix
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/yarnPkgs.nix b/pkgs/applications/version-management/gitlab/yarnPkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/68f9b77d6f74a7080f45257678feda0f96cb0ded.patch
