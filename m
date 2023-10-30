From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Mon, 30 Oct 2023 07:44:55 +0000
Message-ID: <231951.c1784642620@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1784642620
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will wait for him to go into staging

It's only on `staging` because it needs d474c87aff678090f108a23f0b3e521ae0d4e034.  That commit is in `staging-next`, so at the next merge of staging to master I will be able to switch the base branch of #235230 back to `master`.

> I will rebase on @amjoseph-nixpkgs PR for testing the triples for gnu-config,

Oh you don't need to wait for #235230 and in fact you shouldn't, since it causes a mass-rebuild.

Just please check that the CI it adds still passes with (the final version of) this PR.  If it doesn't pass either it found a bug in your PR, or your PR found a bug in the new tests -- either way let me know so we're aware.

I'm thinking ahead to a scenario where this PR merges ahead of the 23.11 branch-off but #235230 doesn't.
