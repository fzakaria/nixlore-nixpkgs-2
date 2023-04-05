From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rPackages: CRAN and BioC update
Date: Wed, 05 Apr 2023 23:15:08 +0000
Message-ID: <224905.patch.0963a3a36b9d@nixpkgs.nixlore.dev>
In-Reply-To: <224905@nixpkgs.nixlore.dev>
References: <224905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224905/commits/0963a3a36b9d08e7b8e046c9642aaeb17422e8f4
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |  96 +++----
 pkgs/development/r-modules/cran-packages.nix | 287 ++++++++++---------
 2 files changed, 201 insertions(+), 182 deletions(-)

[nixlore: this patch is 325019 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0963a3a36b9d08e7b8e046c9642aaeb17422e8f4.patch
