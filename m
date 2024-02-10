From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Sat, 10 Feb 2024 19:42:52 +0000
Message-ID: <229235.c1937104758@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1937104758
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > intermittent
> 
> Could it be caused by [`WLR_LIBINPUT_NO_DEVICES`](https://github.com/swaywm/wlroots/blob/master/docs/env_vars.md#libinput-backend)?
> 
> ```nix
> services.cage.environment = {
>   WLR_LIBINPUT_NO_DEVICES = "1"; # boot up even if no mouse/keyboard connected
> };
> ```
 
@thenbe apologies for the delay.

Included this in my configuration of `cage` and it works! Thank you so much for the suggestion.

Any ideas why this makes `cage` work?
