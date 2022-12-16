From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 16 Dec 2022 14:33:33 +0000
Message-ID: <117126.r1220946332@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#pullrequestreview-1220946332
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I feel like this is in good shape to merge now. If any issues would appear, they might better be solved in separate issues/PR

Big thanks to @Izorkin for your patience on this. 21 months is a long time for a PR, even on Nixpkgs. I'm glad that we finally have a working setup for remote postgresql and I'm especially glad about the additional test coverage here. The newly modularized testing infrastructure will prove it's use in the future, I'm sure.

I additionally checked, that both tests run through:

```
nix build .#nixosTests.mastodon.standard
nix build .#nixosTests.mastodon.remote-postgresql
```

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
