From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux broken on macOS
Date: Sun, 21 Jun 2020 21:51:39 +0000
Message-ID: <91185.c647186378@nixpkgs.nixlore.dev>
In-Reply-To: <91185@nixpkgs.nixlore.dev>
References: <91185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91185#issuecomment-647186378
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The file you mentioned is a nixos module, that's no relevant for other platforms, including non nixos linux distributions.

You're absolutely right. Sorry about that, I'm new to the project and missed that fact in the path.



> > There seems to be a significant number of maintainers for this package based on what I've seen in GitHub. Sorry for notifying you all, I have no idea who would have been the best person to notify.
> 
> I don't know what you're talking about, there are only two maintainers:
> 
> ```
> maintainers = with stdenv.lib.maintainers; [ thammers fpletz ];
> ```
> 
> (taken from pkgs/tools/misc/tmux/default.nix)
> 
> Also what @LnL7 said. I propose to close this, as this is not an issue with the module.

Ah, I must have missed that - thanks for pointing that out for me.

> I think I remember this error, it comes from home-manager https://github.com/rycee/home-manager/blob/1f174f668109765183f96b43d56ee24ab02c1c05/modules/programs/tmux.nix#L306.
> You can set `secureSocket = false` as a workaround:
> 
> ```nix
> tmux = {
>   enable = true;
>   secureSocket = false;
> };
> ```
> 
> Closing since it doesn't belong to nixpkgs

I see what you mean, still getting used to Nix, so I appreciate the response. Thanks!

> In other words please open this issue in either home-manager or darwin-nix depending what module you are using, thanks!

Appreciate you all taking the time to set me off in the right direction. Apologies if I've derailed you all from your current work.

And thank you for putting your effort into this project - I'm absolutely loving it, despite going through the ol' learning curve 😅
