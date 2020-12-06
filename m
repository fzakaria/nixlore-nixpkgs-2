From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J standard library not working/included
Date: Sun, 06 Dec 2020 10:55:46 +0000
Message-ID: <106034.c739486002@nixpkgs.nixlore.dev>
In-Reply-To: <106034@nixpkgs.nixlore.dev>
References: <106034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106034#issuecomment-739486002
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only really use J as a console calculator, but it should be totally
doable to package jqt as well I think

On Sun, 6 Dec 2020, 10:17 Michael Raskin, <notifications@github.com> wrote:

> >I'm very new to J, but in trying to follow the "Primer" I was instructed
> to run `load 'debug'` and got the following result.
> >```J
> > load 'debug'
> >not found:
> /nix/store/pwrzpvk8gh4np2pd26g0lrwrniz152kc-j-901/share/j/addons/ide/qt/debugs.ijs
> >|file name error: script
> >| 0!:0 y[4!:55<'y'
> >```
> >I'm not sure what's going on here, but I'd love to know if there's a fix,
> thanks.
> >@7c6f434c @Synthetica9
>
> Hmmm, apparently using anything Qt from J requires also building the stuff
> from qtide repository in addition to just J (which is built as console-only
> now)
>
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/106034#issuecomment-739476412>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABV7PJ4U3NDY6MVGNFUK6RTSTND4BANCNFSM4UO63ZCA>
> .
>
