From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/k3s: remove stale test reference
Date: Thu, 03 Feb 2022 05:03:37 +0000
Message-ID: <157943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157943
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/142706 renamed this test, but the old 'k3s' one wasn't removed from all-tests.

Fix that.


###### Things done

- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

Tested via:

```
$ nix-build -A nixosTests.k3s-single-node
$ nix-build -A nixosTests.k3s-single-node-docker
```

and verified both passed on my machine.

ty for the pointer on the other issue @zowoq, much appreciated!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157943
base-commit: 09ca0f5a50ed9d91e2612a1ad467bf6f10d3cd63
