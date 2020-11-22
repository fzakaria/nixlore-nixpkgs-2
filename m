From: "Jeff Slight" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] [20.09] gitlab: 13.0.14 -> 13.4.3
Date: Sun, 22 Nov 2020 11:23:54 +0000
Message-ID: <104587.patch.15e975d57b3c@nixpkgs.nixlore.dev>
In-Reply-To: <104587@nixpkgs.nixlore.dev>
References: <104587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104587/commits/15e975d57b3caf74b3db185b525108543231ea41
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

13.4.3

(cherry-picked from commit c16a97738623b85eaa685eb1e1b5f16182641215)
---
 .../version-management/gitlab/data.json       |   14 +-
 .../version-management/gitlab/default.nix     |    6 +-
 .../version-management/gitlab/gitaly/Gemfile  |   10 +-
 .../gitlab/gitaly/Gemfile.lock                |   46 +-
 .../gitlab/gitaly/default.nix                 |    6 +-
 .../version-management/gitlab/gitaly/deps.nix |   12 +-
 .../gitlab/gitaly/fix-executable-check.patch  |   10 +-
 .../gitlab/gitaly/gemset.nix                  |   68 +-
 .../gitlab/gitlab-shell/default.nix           |    8 +-
 .../gitlab/gitlab-shell/deps.nix              | 1564 +++++++--
 .../remove-hardcoded-locations.patch          |   16 +-
 .../gitlab/gitlab-workhorse/default.nix       |    4 +-
 .../gitlab/gitlab-workhorse/deps.nix          |  932 ++++-
 .../gitlab/remove-hardcoded-locations.patch   |   10 +-
 .../version-management/gitlab/rubyEnv/Gemfile |  110 +-
 .../gitlab/rubyEnv/Gemfile.lock               |  616 ++--
 .../gitlab/rubyEnv/gemset.nix                 |  891 +++--
 .../version-management/gitlab/yarnPkgs.nix    | 3008 ++++++++++-------
 18 files changed, 5156 insertions(+), 2175 deletions(-)

[nixlore: this patch is 441961 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitaly/Gemfile b/pkgs/applications/version-management/gitlab/gitaly/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/gitaly/Gemfile.lock b/pkgs/applications/version-management/gitlab/gitaly/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitaly/deps.nix b/pkgs/applications/version-management/gitlab/gitaly/deps.nix
diff --git a/pkgs/applications/version-management/gitlab/gitaly/fix-executable-check.patch b/pkgs/applications/version-management/gitlab/gitaly/fix-executable-check.patch
diff --git a/pkgs/applications/version-management/gitlab/gitaly/gemset.nix b/pkgs/applications/version-management/gitlab/gitaly/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/gitlab-shell/remove-hardcoded-locations.patch
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/deps.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/deps.nix
diff --git a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/yarnPkgs.nix b/pkgs/applications/version-management/gitlab/yarnPkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/15e975d57b3caf74b3db185b525108543231ea41.patch
