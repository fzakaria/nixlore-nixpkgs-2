From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 26 Oct 2022 10:53:55 +0000
Message-ID: <189539.c1291851447@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1291851447
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be good if critical inputs, like the rust code of the fetcher, would trigger a re-build of the FOD once changed.

I already do this for a cherry-picked set of test cases, which will be run automatically by OfBorg whenever the code is changed (see [here](https://github.com/winterqt/nixpkgs/blob/0d08258948611837831221c195e56875b6fe86f3/pkgs/build-support/node/fetch-npm-deps/default.nix#L21)).
