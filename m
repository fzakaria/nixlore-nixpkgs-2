From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Encourage maintainers to test cross-building
Date: Fri, 28 Aug 2020 22:00:32 +0000
Message-ID: <96568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96568
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

At the current state of things, if feels like cross-building packages (eg. ` nixpkgs.crossSystem = { system = "aarch64-linux"; config = "aarch64-unknown-linux-gnu"; }`) break quite often or is quite often already broken.
This change hopes to encourage package maintainers to test for cross-building of packages as part of testing pull requests.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96568
base-commit: a8b95d8b0043683f29d1044d7aeefac9f2651d4d
