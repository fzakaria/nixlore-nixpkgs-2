From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] apache-airflow: 2.5.1 -> 2.6.0
Date: Sun, 14 May 2023 22:23:52 +0000
Message-ID: <231944.patch.6418a27484a9@nixpkgs.nixlore.dev>
In-Reply-To: <231944@nixpkgs.nixlore.dev>
References: <231944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231944/commits/6418a27484a936c9b6fa1b5882aa4e74930c968a
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apache-airflow/default.nix |   21 +-
 .../apache-airflow/package.json               |   28 +-
 .../apache-airflow/providers.nix              |   82 +-
 .../apache-airflow/update-providers.py        |    1 +
 .../python-modules/apache-airflow/yarn.lock   | 1940 +++++++++++++---
 .../python-modules/apache-airflow/yarn.nix    | 1952 ++++++++++++++---
 pkgs/servers/apache-airflow/default.nix       |   39 +
 pkgs/top-level/all-packages.nix               |    2 +-
 8 files changed, 3450 insertions(+), 615 deletions(-)
 create mode 100644 pkgs/servers/apache-airflow/default.nix

[nixlore: this patch is 350336 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
diff --git a/pkgs/development/python-modules/apache-airflow/package.json b/pkgs/development/python-modules/apache-airflow/package.json
diff --git a/pkgs/development/python-modules/apache-airflow/providers.nix b/pkgs/development/python-modules/apache-airflow/providers.nix
diff --git a/pkgs/development/python-modules/apache-airflow/update-providers.py b/pkgs/development/python-modules/apache-airflow/update-providers.py
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.lock b/pkgs/development/python-modules/apache-airflow/yarn.lock
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.nix b/pkgs/development/python-modules/apache-airflow/yarn.nix
diff --git a/pkgs/servers/apache-airflow/default.nix b/pkgs/servers/apache-airflow/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6418a27484a936c9b6fa1b5882aa4e74930c968a.patch
