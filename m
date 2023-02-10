From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: improve cargoHash instructions
Date: Fri, 10 Feb 2023 12:41:12 +0000
Message-ID: <215661.r1293079252@nixpkgs.nixlore.dev>
In-Reply-To: <215661@nixpkgs.nixlore.dev>
References: <215661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215661#pullrequestreview-1293079252
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs to go to [staging](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).

Also: can you use the PR description in your commit description(s)?

Lastly, nit, but I think it would make sense to use `cargoSetupHook` or `rustPlatform.cargoSetupHook` (the former has been used in previous commits, the latter is used for other members of `rustPlatform` -- the latter is probably preferable I'd say), but definitely not `cargo-setup-hook`, as we tend to use attribute set names in commit messages when applicable (OfBorg does some things based on the attribute set name in a commit message -- even if they wouldn't apply here, I'd argue we shouldn't break convention).
