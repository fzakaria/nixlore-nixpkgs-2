From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Sat, 23 Jan 2021 22:32:14 +0000
Message-ID: <110473.c766190040@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-766190040
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mjlbach My `xauth list` and `$DISPLAY` inside the container (Fedora 32):
> 
> ```shell
> $ xauth list
> watchmen/unix:  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxx
> #ffff#77617463686d656e#:  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxx
> 
> $ echo $DISPLAY 
> :1
> ```
> 
> My NixOS runs Gnome + GDM.

That matches what I get on a Fedora host as well, so I think we can safely say this is a KDE issue and not a NixOS issue :)
