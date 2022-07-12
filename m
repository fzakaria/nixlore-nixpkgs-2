From: "Tomas Drtina" <tomas.drtina@blindspot.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.apache-airflow: include package.json CI fails if `package.json`, `yarn.lock` or `yarn.nix` are missing.
Date: Tue, 12 Jul 2022 14:28:52 +0000
Message-ID: <181234.patch.8fcdb40f383c@nixpkgs.nixlore.dev>
In-Reply-To: <181234@nixpkgs.nixlore.dev>
References: <181234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181234/commits/8fcdb40f383c71894c05dfc5ab1a815d00589c97
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apache-airflow/default.nix |     3 +-
 .../apache-airflow/frontend.nix               |    21 +-
 .../apache-airflow/package.json               |   109 +
 .../python-modules/apache-airflow/yarn.lock   | 10225 +++++++++++++++
 .../python-modules/apache-airflow/yarn.nix    | 10645 ++++++++++++++++
 5 files changed, 20988 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/python-modules/apache-airflow/package.json
 create mode 100644 pkgs/development/python-modules/apache-airflow/yarn.lock
 create mode 100644 pkgs/development/python-modules/apache-airflow/yarn.nix

[nixlore: this patch is 974963 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
diff --git a/pkgs/development/python-modules/apache-airflow/frontend.nix b/pkgs/development/python-modules/apache-airflow/frontend.nix
diff --git a/pkgs/development/python-modules/apache-airflow/package.json b/pkgs/development/python-modules/apache-airflow/package.json
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.lock b/pkgs/development/python-modules/apache-airflow/yarn.lock
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.nix b/pkgs/development/python-modules/apache-airflow/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8fcdb40f383c71894c05dfc5ab1a815d00589c97.patch
