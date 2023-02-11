From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: improve cargoHash instructions
Date: Sat, 11 Feb 2023 10:34:11 +0000
Message-ID: <215661.c1426693206@nixpkgs.nixlore.dev>
In-Reply-To: <215661@nixpkgs.nixlore.dev>
References: <215661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215661#issuecomment-1426693206
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs to go to [staging](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).

Done :+1:

> Also: can you use the PR description in your commit description(s)?

Done :+1:

> Lastly, nit, but I think it would make sense to use `cargoSetupHook` or `rustPlatform.cargoSetupHook` (the former has been used in previous commits, the latter is used for other members of `rustPlatform` -- the latter is probably preferable I'd say), but definitely not `cargo-setup-hook`, as we tend to use attribute set names in commit messages when applicable (OfBorg does some things based on the attribute set name in a commit message -- even if they wouldn't apply here, I'd argue we shouldn't break convention).

I have used `rustPlatform.cargoSetupHook` instead of `cargo-setup-hook` :+1:

EDIT: Arg! :disappointed: I see something went wrong rebasing on staging, as all people have been added as reviewer. Sorry for the notification! From what I can tell I did first force pushed and afterwards change the base branch on GitHub. Should it be the other way around?
