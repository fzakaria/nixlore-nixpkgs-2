From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Mon, 24 Jul 2023 16:15:18 +0000
Message-ID: <143732.c1648215697@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-1648215697
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't resurrect `supported.nix`.
> 
> We are trying to move _away_ from having a "blessed platform list" in `examples.nix` that people can fight over, and towards passing arguments to `nixpkgsFun`.

This is contradictory though with the RFC regarding supported platform tiers. We _at least_ need a way to organize the blessed platform list that is supported by the official nixpkgs CI that outputs signed NARs for cache.nixos.org.

We can call it nixpkgs-ci-platforms.nix if you prefer it.
