From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "firejail: Remove symlink check patch"
Date: Fri, 24 Sep 2021 08:24:48 +0000
Message-ID: <139297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139297
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#138514

I'm not sure about the impact of these changes and would like to revert it. It is still a bug in `firejail` but we need a proper fix for this. I circumvent this issue in `orjail` by removing `--hostname` firejail-argument which should be an optional parameter.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139297
base-commit: 39e8ec2db68b863543bd377e44fbe02f8d05864e
