From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Thu, 18 Aug 2022 16:00:33 +0000
Message-ID: <186692.c1219668230@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1219668230
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-repl> y = import <nixpkgs> {}                        
> 
> nix-repl> x = import (builtins.getFlake "github:leiserfg/nixpkgs/update-godot") {}         
> 
> nix-repl> x.alsa-lib.version
> "1.2.6.1"
> 
> nix-repl> y.alsa-lib.version                                                       
> "1.2.7.2"
> ```
>
> This may explain some of the behavior. Your PR is based on alsa 1.2.6.1, whereas my system is based on alsa 1.2.7.2.
>
> `alsa-lib` in Nixpkgs was updated recently via
>
>     * [a1edc2f](https://github.com/NixOS/nixpkgs/commit/a1edc2fe67a6efd0c4fd0febb8008091daa5c2ef)
>
>     * [020ca65](https://github.com/NixOS/nixpkgs/commit/020ca659d7fd00f117c6aa308d1aaa276480f1f8)

If that works then It should be fine if I just rebase the PR on top of a more recent commit of master.
