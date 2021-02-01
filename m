From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [20.09] Staging next
Date: Mon, 01 Feb 2021 22:02:46 +0000
Message-ID: <111612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111612
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gather and deliver staging changes.

###### Things done

 - [ ] merge staging PRs
    - [ ] [base:staging](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+base%3Astaging-20.09)
    - [ ] [base:release](https://github.com/NixOS/nixpkgs/pulls?page=2&q=is%3Apr+is%3Aopen+base%3Arelease-20.09) (if mass-rebuild)
    - [ ] [base: wrong branch](https://github.com/NixOS/nixpkgs/pulls?page=2&q=is%3Apr+is%3Aopen+base%3Anixos-20.09)
 - [ ] unmark as draft
 - [ ] build on hydra

Hydra eval from previous cycle https://hydra.nixos.org/eval/1646124

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111612
base-commit: 3acad94492f3c2cc271b8f3d05e84539c31bdec7
