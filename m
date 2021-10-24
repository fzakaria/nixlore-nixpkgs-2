From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Sun, 24 Oct 2021 01:32:33 +0000
Message-ID: <142706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's a PR against k3s that I suspect might not play nice with docker (https://github.com/NixOS/nixpkgs/pull/134365).

Add a test so that we can do some minimal verification of PRs of that sort.

Also polish the existing test a little.

I'd still like a multi-node cluster test, but that'll come separately, and this seems reasonable to land in the meanwhile.

###### Things done

- [x] Tested via one or more NixOS tests: yes, they both pass

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142706
base-commit: 0309332f76707dbc699c4a2e63686b88d6e256c3
