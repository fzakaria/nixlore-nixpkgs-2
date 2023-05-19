From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/options: nullable mkPackageOption
Date: Fri, 19 May 2023 10:26:48 +0000
Message-ID: <232808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232808
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is sometimes useful to allow setting a package option to `null` to skip installing the package. See https://github.com/nix-community/home-manager/pull/3668#issuecomment-1554044171 for example.

No manualHTML diff, haven't tested beyond that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232808
base-commit: 35f44ec33076109ba47666d2bdfec31588aa3604
