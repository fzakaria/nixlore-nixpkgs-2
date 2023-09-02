From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] feat: vault-ssh-helper
Date: Sat, 02 Sep 2023 14:10:40 +0000
Message-ID: <252638.rc1313839775@nixpkgs.nixlore.dev>
In-Reply-To: <252638.patch.ef2e3e30ce5b@nixpkgs.nixlore.dev>
References: <252638@nixpkgs.nixlore.dev> <252638.patch.ef2e3e30ce5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252638#discussion_r1313839775
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Please split this change into a separate commit titled `maintainers: add lpostula`.
Meaning, three commits in total:
1. `maintainers: add lpostula`
1. `vault-ssh-helper: init at 0.2.1` 
1. `nixosTests.vault-ssh-helper: init` (or `nixos/tests/vault-ssh-helper: init`)

to comply with the contribution guidelines.
Thanks!
