From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/argonone: init
Date: Tue, 13 Jun 2023 09:23:19 +0000
Message-ID: <167907.c1588897979@nixpkgs.nixlore.dev>
In-Reply-To: <167907@nixpkgs.nixlore.dev>
References: <167907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167907#issuecomment-1588897979
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM
> 
> --
> 
> For using this module, it is necessary to add nixos-hardware to flake.nix: `{ inputs.nixos-hardware.url = "github:NixOS/nixos-hardware/master"; }`
> 
> Then, load module: `{ imports = [ nixos-hardware.nixosModules.raspberry-pi-4 ]; }`
> 
> Activate argonone: `{ hardware.argonone.enable = true; }`

Where would I put the import - is it configuration.nix (that I load as a module for my nixos system)? How do I make it available there?
