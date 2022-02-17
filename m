From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Thu, 17 Feb 2022 23:40:21 +0000
Message-ID: <160289.c1043629771@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-1043629771
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin
> 
> > I can repro
> 
> How?
> 
> Here's a fix for a deadlock involving CurlDownloader and the interrupt handlers. May or may not be related. Does it repro with this fix applied?
> 
>     * [Fix deadlocked nix-daemon zombies on darwin #3294 nix#6052](https://github.com/NixOS/nix/pull/6052)

Sorry I should have said that I have the same issue.

I'll apply that pr and see if I get this issue anymore
