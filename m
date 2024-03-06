From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Wed, 06 Mar 2024 18:20:00 +0000
Message-ID: <254790.c1981517766@nixpkgs.nixlore.dev>
In-Reply-To: <254790@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#issuecomment-1981517766
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is the intersection of tagged enum types with RFC42 -- when we're exposing an application's config structure directly rather than wrapping it with our own thing, we need to be able to type config without deciding its shape ourselves.

That's the first time I hear that; this PR just uses disko as a motivating example which could also work with https://github.com/NixOS/nixpkgs/pull/284551.

Can I see a RFC42 `settings` option where such a `taggedSubmodule` type would be appropriate?
