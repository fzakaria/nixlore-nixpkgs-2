From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: use lib.systems.equals for crossSystem
Date: Tue, 12 Sep 2023 19:02:31 +0000
Message-ID: <254763.r1622934635@nixpkgs.nixlore.dev>
In-Reply-To: <254763@nixpkgs.nixlore.dev>
References: <254763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254763#pullrequestreview-1622934635
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a good improvement.

Could you add a test? We have some in `pkgs/test`. Not sure about the best place. This might take a new kind of test that warrants its own file. `pkgs/test/top-level/default.nix`? You could write some `assert` expressions and end with a `pkgs.emptyFile` so that it's `nix-build`-able.
