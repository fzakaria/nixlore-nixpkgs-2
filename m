From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: disable the gdm services as it is redundant
Date: Wed, 11 Aug 2021 23:47:36 +0000
Message-ID: <133304.c897234422@nixpkgs.nixlore.dev>
In-Reply-To: <133304@nixpkgs.nixlore.dev>
References: <133304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133304#issuecomment-897234422
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Super new to Nix / Nix OS, so not sure how to test the change. I couldn't find any relevant tips in [the manual](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-module-updates) on how to review module changes. Would love to give it a try if I get some guidance! :)
> 
> @skogsbrus in this case it is super simple to test this change (I did so myself because the change here is so simple), just add to your `/etc/nixos/configuration.nix`:
> 
> ```nix
> systemd.services.gdm.enable = false;
> ```
> 
> And rebuild your system as usual with `nixos-rebuild`.


Hah I forgot the easiest way
