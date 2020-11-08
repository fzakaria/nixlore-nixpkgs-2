From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Sun, 08 Nov 2020 15:47:38 +0000
Message-ID: <101218.r525820241@nixpkgs.nixlore.dev>
In-Reply-To: <101218@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218#pullrequestreview-525820241
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: The API barely moves, the module quality rise quite significantly.

Great job!

Overall LGTM.

I was wondering how to plug a `passthru.tests` to unbound. It'd be something nice to have. Sadly, I did not find any solution.

Obviously, we'd need the systemd support to run the VM test, which default to false in `pkgs/tools/networking/unbonud/default.nix`. I don't see any way to automatically run the VM test on a `unbound/default.nix` version update :( At least not a way to force ofborg to re-evaluate the test. Maybe I'm missing something.

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
