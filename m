From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-sound-switcher: 2.3.7 -> 2.3.9
Date: Sat, 10 Dec 2022 07:52:52 +0000
Message-ID: <174422.c1345176791@nixpkgs.nixlore.dev>
In-Reply-To: <174422@nixpkgs.nixlore.dev>
References: <174422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174422#issuecomment-1345176791
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The indicator applet is missing the icon for me (running Sway), please check if this is a problem for you too.
> 
> I run sway wm. After the recent update, it stopped working completely. I got it to work by making the following change. But it doesn't fix the icon issue. The icon is just empy/invisible
> 
> ```nix
> (pkgs.indicator-sound-switcher.overrideAttrs (attrs: {
>       nativeBuildInputs = attrs.nativeBuildInputs
>         ++ [ pkgs.gobject-introspection ];
>     }))
> ```

Maybe you could open a PR for fixing this issue in the package itself :)
