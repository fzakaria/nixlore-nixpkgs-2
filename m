From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3packages.bme680: Mark Linux only as upstream
Date: Tue, 01 Dec 2020 17:42:49 +0000
Message-ID: <105500.c736711079@nixpkgs.nixlore.dev>
In-Reply-To: <105500@nixpkgs.nixlore.dev>
References: <105500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105500#issuecomment-736711079
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Can you mention your source?
> > > [https://github.com/pimoroni/bme680-python/blob/master/packaging/debian/control#L22](https://github.com/pimoroni/bme680-python/blob/master/packaging/debian/control?rgh-link-date=2020-12-01T17%3A42%3A10Z#L22)
> > 
> > 
> > Debian only packages for Linux and maybe kfreebsd. I am sure macOS will have different I2C interfaces.
> 
> Oh yeah, what I meant was, shouldn't this be `platform.unix` then? Or does that include Darwin as well?

it does.
