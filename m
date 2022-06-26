From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Sun, 26 Jun 2022 04:07:11 +0000
Message-ID: <178880.c1166413123@nixpkgs.nixlore.dev>
In-Reply-To: <178880@nixpkgs.nixlore.dev>
References: <178880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880#issuecomment-1166413123
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It seems this broke the integration test? Can you have a quick look into that? I assume it works fine on your machine?
> > 
> > 
> > Nope, `cd nixos/tests && nix-build ./keepassxc.nix` also fails without my change, so this is unrelated.
> 
> I am not sure if we want to merge this with broken tests. I would appreciate it if those where fixed, too.

Sure, I'd appreciate that as well, but regardless of the fix I propose.

Tests are already broken without my change and blocking this PR seems counter-productive and unfair.
I would just stop contributing if I'd be required to fix someone else's regressions before fixing stuff I'm interested in.
