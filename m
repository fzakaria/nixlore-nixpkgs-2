From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citron: init at 0.15.0
Date: Sat, 02 Sep 2023 20:17:43 +0000
Message-ID: <250939.c1703928384@nixpkgs.nixlore.dev>
In-Reply-To: <250939@nixpkgs.nixlore.dev>
References: <250939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250939#issuecomment-1703928384
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> esult of `nixpkgs-review pr 250939` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
>
>
>   1 package built:
>
>
>
>
- citron
>
>
>
>
>
>
>
> Tested binary, and works as expected (except `citron network`, but that might be due to my setup).

Thanks for testing.
I typically don't use the networking feature, but iirc, it requires the ability interface being defined in a config file placed in XDG_CONFIG_DIR.
Maybe it's worth to propose some sane fallback upstream, if no interface is configured.
