From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Tue, 03 Oct 2023 11:24:31 +0000
Message-ID: <242009.c1744763338@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1744763338
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > OK, so the KWin part just doesn't work, so I've tried to minimize the change to just be Weston.
> 
> How is that happened? I patch nixpkgs with the changes I proposed for this and sddm wayland works just fine with kwin.

After applying all the patches KWin works (not sure about the InputMethod stuff, I only tested with Weston).

> > It's missing support for things like DPMS
> 
> Is this a typo? KWin is advanced while Weston is basic.
>
> > and it's just diverging from upstream for ... what exactly?
> 
> For proper functionality. I bet there will be a lot of problems with Weston.

The only I have noticed with Weston that doesn't happen with KWin is the unnecessary modeset, which is purely cosmetic. Upstream default is Weston, and I guess that means it at least works somewhat properly.
