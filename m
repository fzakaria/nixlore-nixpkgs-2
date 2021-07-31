From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollum: add additional dependencies
Date: Sat, 31 Jul 2021 09:51:43 +0000
Message-ID: <130683.c890322040@nixpkgs.nixlore.dev>
In-Reply-To: <130683@nixpkgs.nixlore.dev>
References: <130683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130683#issuecomment-890322040
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, sorry for the delay. I'm somewhat new to ruby packaging. How did you regenerate the `gemset.nix` and `Gemfile.lock` files?
> 
> Also this doesn't completely close the issue, as [Pod and ReStructuredText](https://github.com/gollum/gollum#markups) are still missing, right? Not that those would be necessary to merge this.

i added the gems to the gemfile and then ran
```
nix-shell -p bundix icu zlib cmake pkg-config openssl
bundix -l
```
in pkgs/applications/misc/gollum
https://nixos.org/manual/nixpkgs/stable/#developing-with-ruby
