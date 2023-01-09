From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openbbterminal: init at 2.1.0
Date: Mon, 09 Jan 2023 14:19:44 +0000
Message-ID: <209882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209882
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a WIP effort to package OpenBBTerminal (and its numerous dependencies).

Some patches in here merely update python libs that are outdated for OpenBBTerminal. I even took some patches from some other PR (cannot remember which one, sorry).

The expression for OpenBBTerminal is quite massive, as there are a lot of packages that are not in nixpkgs yet.
I would like to keep them this way until everything works (which it does not yet, because I am running into some issues I hope someone can have a look at) and split up the dependencies into individual packages later on.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209882
base-commit: ce4eb9091e246b833d525f2eacea57e3d79f6258
