From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/generators/toKeyValue: add `indent` parameter
Date: Sat, 22 Jul 2023 11:51:36 +0000
Message-ID: <244819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244819
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toKeyValue is generic enough that it is sometimes used as part of other format generators, where it might be useful to specify the indentation level.

Context: https://github.com/nix-community/home-manager/pull/4263#discussion_r1271283136

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244819
base-commit: f465da166263bc0d4b39dfd4ca28b777c92d4b73
