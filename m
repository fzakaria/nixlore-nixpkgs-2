From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.homeassistant: build homeassistant package (proposal)
Date: Mon, 03 Jan 2022 21:01:14 +0000
Message-ID: <152331.c1004355349@nixpkgs.nixlore.dev>
In-Reply-To: <152331@nixpkgs.nixlore.dev>
References: <152331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152331#issuecomment-1004355349
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have some simple code for installing custom components that might be worth exploring separately.
> 
> Ideally it would boil down to something like
> 
> ```
>   services.home-assistant.customComponents = [ pkgs.custom_component_foo` ];
> ```
> 
> And the output would be linked into the appropriate directory.

@mweinelt I have something like this in my own config, see:
* https://github.com/graham33/nur-packages/blob/master/modules/home-assistant-extras/default.nix#L9-L14
* https://github.com/graham33/nur-packages/blob/master/pkgs/build-support/build-home-assistant-custom-component/default.nix
* https://github.com/graham33/nur-packages/blob/master/pkgs/tesla-custom-component/default.nix

Maybe this could be improved into something that could be upstreamed, I'd be happy to work on it.  LMK what you think.
