From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Add a massive test and do a slight refactor
Date: Sat, 11 Dec 2021 15:12:07 +0000
Message-ID: <149837.r829536902@nixpkgs.nixlore.dev>
In-Reply-To: <149837@nixpkgs.nixlore.dev>
References: <149837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149837#pullrequestreview-829536902
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Huge thanks for the extended VM test and adding it to `systemd.passthru.tests`! <3

I only briefly reviewed the `handleModifiedUnit` extraction into a subroutine via `git show --color-moved --color-moved-ws=allow-indentation-change 393c72184986e66f2e72cf0d7e6c0476447c10b6` but that looks functionally identical to me (as expected/intended) so it should be fine.

I didn't properly review the extended Python test script yet (I'll take a look later out of interest) but that shouldn't really be able to make anything worse anyway :)

So +1 and thanks from me.
CI successfully ran the switchTest: /nix/store/bkbgsj2lv7y5bawyccswjs0r404cz3nq-vm-test-run-switch-test

Reviewed-by: primeos <primeos@users.noreply.github.com>
