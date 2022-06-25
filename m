From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/argonone: init
Date: Sat, 25 Jun 2022 00:22:11 +0000
Message-ID: <167907.r1019236957@nixpkgs.nixlore.dev>
In-Reply-To: <167907@nixpkgs.nixlore.dev>
References: <167907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167907#pullrequestreview-1019236957
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

--

For using this module, it is necessary to add nixos-hardware to flake.nix:
`{ inputs.nixos-hardware.url = "github:NixOS/nixos-hardware/master"; }`

Then, load module:
`{  imports = [ nixos-hardware.nixosModules.raspberry-pi-4 ]; }`

Activate argonone:
`{ hardware.argonone.enable = true; }`

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
