From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integrated keyboard doesn't work on Braswell device
Date: Wed, 27 Oct 2021 20:43:40 +0000
Message-ID: <143223.c953296070@nixpkgs.nixlore.dev>
In-Reply-To: <143223@nixpkgs.nixlore.dev>
References: <143223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143223#issuecomment-953296070
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The actual resolution, if I understand right and that it indeed the underlying issue, would be adding `pinctrl-cherryview`, the module, to `all-hardware.nix`.~~

~~Unless there is a bug with it being a module.~~
