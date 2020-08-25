From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cage: supply pamEnvironment
Date: Tue, 25 Aug 2020 00:21:22 +0000
Message-ID: <96218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96218
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, you don’t get any of the sessionVariables in the cage
application. Things like XDG_DATA_DIRS, XCURSOR_PATH, etc. are
missing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96218
base-commit: ab247348cbce60cf2c6b8a4a3ce70e25528265c0
