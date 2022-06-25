From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Sat, 25 Jun 2022 22:29:34 +0000
Message-ID: <178880.c1166371921@nixpkgs.nixlore.dev>
In-Reply-To: <178880@nixpkgs.nixlore.dev>
References: <178880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880#issuecomment-1166371921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems this broke the integration test? Can you have a quick look into that? I assume it works fine on your machine?
> 
> Nope, `cd nixos/tests && nix-build ./keepassxc.nix` also fails without my change, so this is unrelated.

I am not sure if we want to merge this with broken tests. I would appreciate it if those where fixed, too.
