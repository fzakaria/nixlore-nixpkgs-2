From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Sat, 13 May 2023 10:36:02 +0000
Message-ID: <194207.c1546618385@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1546618385
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, that's a pretty good idea and way better than effectively doing two rounds of evaluations of `config` (for `nixpkgs`), so I'm in favor :+1: 

>  The only downside (I think) of these solutions is that they're not readable on the NixOS side, although arguably such code could just read from pkgs.config instead.

It'd be nice to ensure that users get a somewhat usable eval error (or warning at least) when referencing `config.nixpkgs.config` rather than `pkgs.config`, though I'm not (yet) sure if that's doable in a reasonable manner (and if so, how).

Will close this PR for now. Adding this suggestion to my todo list, but it'll take a moment until I get to it, so feel free to go ahead if you have the motivation & capacity currently :smile:
