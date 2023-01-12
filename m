From: "Hadi" <hadilashkari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: generate package.xml in packages' directory
Date: Thu, 12 Jan 2023 15:21:15 +0000
Message-ID: <210372.patch.181e0e91ba9f@nixpkgs.nixlore.dev>
In-Reply-To: <210372@nixpkgs.nixlore.dev>
References: <210372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210372/commits/181e0e91ba9f1d57d608d8b0e95278fbc14c9711
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../androidenv/deploy-androidpackages.nix     |   59 +
 pkgs/development/mobile/androidenv/mkrepo.rb  |   75 +-
 pkgs/development/mobile/androidenv/repo.json  | 9031 ++++++++++++++++-
 3 files changed, 8706 insertions(+), 459 deletions(-)

[nixlore: this patch is 412415 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/181e0e91ba9f1d57d608d8b0e95278fbc14c9711.patch
