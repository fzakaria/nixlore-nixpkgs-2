From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/flakehub-push: introduce
Date: Wed, 27 Sep 2023 14:07:53 +0000
Message-ID: <257651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257651
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This workflow does not introduce a new feature, since nixpkgs is already [mirrored](https://github.com/DeterminateSystems/flakehub-mirror) [in FlakHub](https://flakehub.com/flake/NixOS/nixpkgs).

Sadly, this mirroring only happens twice per-day. By adding this workflow, we solve this by doing the push ourselves wherever new commits appear in the right branches. 

## Things done

Doesn't fit anything on the template's checklist.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257651
base-commit: 6fc0c3eaa92d17459b3219265110b90d6b64470a
