From: "Florian Beeres" <yuuki@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: init multiple packages
Date: Thu, 15 Oct 2020 14:36:01 +0000
Message-ID: <100606.patch.b1b63b66c943@nixpkgs.nixlore.dev>
In-Reply-To: <100606@nixpkgs.nixlore.dev>
References: <100606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100606/commits/b1b63b66c943dba607789010014887ec51483994
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit combines several individual PRs which would have resulted in
merge conflicts in the generated JSON files. Instead, the "generate.sh"
script is only ran once.

Due to "makam" not building on MacOS in the form it was originally added
in the PR I made some adjustments to this diff.

List of added packages:

- nodePackages.clubhouse-cli: init at 2.1.0
- nodePackages.makam: init at 0.7.17
- nodePackages.inliner: init at 1.13.1
- nodePackages.sass: init at 1.27.0
- nodePackages.undollar: init at 1.0.0

Co-authoring is used to preserve contributions.

Co-authored-by: Changlin Li <mail@changlinli.com>
Co-authored-by: Pasquale <p3dimaria@hotmail.it>
Co-authored-by: Teodoro Freund <teodoro.freund@tweag.io>
Co-authored-by: Tobias Mayer <tobim@fastmail.fm>
Co-authored-by: vladki <vlad@kirillov.im>
---
 pkgs/development/node-packages/default.nix    |   12 +
 .../node-packages/node-packages.json          |    5 +
 .../node-packages/node-packages.nix           | 5739 +++++++++++------
 3 files changed, 3676 insertions(+), 2080 deletions(-)

[nixlore: this patch is 449637 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b1b63b66c943dba607789010014887ec51483994.patch
