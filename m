From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Tue, 18 May 2021 15:29:02 +0000
Message-ID: <123433.c843271309@nixpkgs.nixlore.dev>
In-Reply-To: <123433@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#issuecomment-843271309
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something I wanted to mention is that to support all the available features, you have to use the NixOS module. CPU & GPU optimisations require this package to be installed with NixOS, so Polkit can pick up the actions defined in `share/polkit-1/actions`. Rencing also depends on the capabilities set up in the NixOS module.
> 
> Does anyone know if there's a good way to communicate this, so people don't accidentally install `gamemode` with nix-env / home-manager expecting the optimisations to work?

I think a note at NixOS manual or nixos.wiki is a good start, search engines will probably pick it fast.
