From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 07 Sep 2020 19:45:13 +0000
Message-ID: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This introduces a new type `orderOf` for representing partially ordered sets (or equivalently, [directed acyclic graphs](https://en.wikipedia.org/wiki/Directed_acyclic_graph))
![2020-09-08_17-14](https://user-images.githubusercontent.com/20525370/92495074-c229f580-f1f6-11ea-8d7f-08388dd770ef.png)

This is similar in functionality as the [dag type](https://github.com/nix-community/home-manager/blob/249650a07ee2d949fa599f3177a8c234adbd1bee/modules/lib/types-dag.nix) in home-manager.

Ping @rycee @roberth 

###### Things done

- [x] Wrote tests
- [x] Wrote docs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97392
base-commit: aeda8fef86aaab6fc2f2bcb6f675fffbddd59a0d
