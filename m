From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Fri, 17 Mar 2023 19:20:22 +0000
Message-ID: <221361.c1474300541@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1474300541
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I'm just realizing that a `unionSubpath ./. [ "lib" "nixos/modules" ]` isn't actually composable, because it doesn't take source-like's as inputs, but instead just strings. While `unionPath` in this implementation also doesn't compose, it can be made to work, and it would fit in well (see the `extend` in [source combinators](https://github.com/NixOS/nixpkgs/pull/112083))
