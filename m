From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mandoc: Leave shell argument quoting to nix
Date: Sun, 08 May 2022 13:36:28 +0000
Message-ID: <172060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172060
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually crafting a quoted string that otherwise lacks any safe-guards
looks odd.

Use `escapeShellArg` instead before prepending the path.

@sternenseemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172060
base-commit: 7fbfccbc70d229ef482fe6064d63705825e48eb7
