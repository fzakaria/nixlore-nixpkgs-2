From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Sat, 28 Aug 2021 15:56:49 +0000
Message-ID: <135877.c907645871@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-907645871
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> 
>     * nixos-install-tools

I don't really understand why it's failing with nixpkgs-review but it builds fine with `nix-build -A nixos-install-tools`. Maybe the fact that I am using swap during build is making something fail?
