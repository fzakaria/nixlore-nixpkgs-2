From: "Jeff Slight" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 13.6.1 -> 13.7.1
Date: Fri, 25 Dec 2020 03:23:39 +0000
Message-ID: <107558.patch.88ccf96d7e7a@nixpkgs.nixlore.dev>
In-Reply-To: <107558@nixpkgs.nixlore.dev>
References: <107558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107558/commits/88ccf96d7e7aabd2c5115acf5a5dbf3555e9fcea
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitlab/data.json       |   14 +-
 .../version-management/gitlab/gitaly/Gemfile  |    2 +-
 .../gitlab/gitaly/Gemfile.lock                |    6 +-
 .../gitlab/gitaly/default.nix                 |   20 +-
 .../version-management/gitlab/gitaly/deps.nix | 2723 +++++++++++
 .../gitlab/gitaly/gemset.nix                  |    8 +-
 .../gitlab/gitlab-shell/default.nix           |    4 +-
 .../gitlab/gitlab-shell/deps.nix              | 2393 ++++++++++
 .../gitlab/gitlab-workhorse/default.nix       |    6 +-
 .../gitlab/gitlab-workhorse/deps.nix          | 4013 +++++++++++++++++
 .../version-management/gitlab/rubyEnv/Gemfile |   24 +-
 .../gitlab/rubyEnv/Gemfile.lock               |   68 +-
 .../gitlab/rubyEnv/gemset.nix                 |  118 +-
 .../version-management/gitlab/yarnPkgs.nix    |   96 +-
 14 files changed, 9344 insertions(+), 151 deletions(-)
 create mode 100644 pkgs/applications/version-management/gitlab/gitaly/deps.nix
 create mode 100644 pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix
 create mode 100644 pkgs/applications/version-management/gitlab/gitlab-workhorse/deps.nix

[nixlore: this patch is 291507 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
diff --git a/pkgs/applications/version-management/gitlab/gitaly/Gemfile b/pkgs/applications/version-management/gitlab/gitaly/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/gitaly/Gemfile.lock b/pkgs/applications/version-management/gitlab/gitaly/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitaly/deps.nix b/pkgs/applications/version-management/gitlab/gitaly/deps.nix
diff --git a/pkgs/applications/version-management/gitlab/gitaly/gemset.nix b/pkgs/applications/version-management/gitlab/gitaly/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/deps.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/deps.nix
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/yarnPkgs.nix b/pkgs/applications/version-management/gitlab/yarnPkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/88ccf96d7e7aabd2c5115acf5a5dbf3555e9fcea.patch
