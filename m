From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Use `fetchFromGitHub` instead of `fetchurl`.
Date: Fri, 14 Jan 2022 15:01:11 +0000
Message-ID: <155012.c1013202207@nixpkgs.nixlore.dev>
In-Reply-To: <155012@nixpkgs.nixlore.dev>
References: <155012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155012#issuecomment-1013202207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Could you explain what is the purpose of this change. (And also in the commit message.)

I though it would be cleaner to use `fetchFromGitHub` than fetching a single url from php.net.
It makes sense to me to download sources from Github.

Also, I would like to provide `snapshot` builds (relates to https://github.com/fossar/nix-phps/issues/35), so I though this would
be a first step towards it (_even if we are not there yet!_)

>     * I believe we already discussed switching from published tarballs to `fetchFromGitHub` in the past but I cannot find any other reference than [#73151 (comment)](https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347748862).

I guess I was not using Nixos at that time, I don't remember such discussion.
 
>     * This will also break users of `generic.nix` like [nix-phps](https://github.com/fossar/nix-phps) but we probably should not consider this a public API.

Yep, we can update it accordingly on our own quite easily.
