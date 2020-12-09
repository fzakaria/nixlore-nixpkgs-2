From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: fix paradox launchers, and electron apps
Date: Wed, 09 Dec 2020 15:48:08 +0000
Message-ID: <106409.c741860478@nixpkgs.nixlore.dev>
In-Reply-To: <106409@nixpkgs.nixlore.dev>
References: <106409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106409#issuecomment-741860478
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't own or play games affected by this change, but the diff looks good.
> > The only way to find out whether this breaks things or not is to have it on people's machines.
> 
> Yea, not sure who else besides @mweinelt plays on steam.

I do. Something broke quite awfully after steam got automagically updated and I haven't been able to play most of my games since yesterday but I'm not sure if this is related. Every game throws a different set of errors such as `
Failed to create SDL window: Couldn't find matching GLX visual`

Steam itself runs fine but throws:
```
STEAM_RUNTIME has been set by the user to: /steamrt
Can't find 'steam-runtime-check-requirements', continuing anyway
```
