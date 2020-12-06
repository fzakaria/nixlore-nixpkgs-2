From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J standard library not working/included
Date: Sun, 06 Dec 2020 09:17:40 +0000
Message-ID: <106034.c739476412@nixpkgs.nixlore.dev>
In-Reply-To: <106034@nixpkgs.nixlore.dev>
References: <106034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106034#issuecomment-739476412
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm very new to J, but in trying to follow the "Primer" I was instructed to run `load 'debug'` and got the following result.
>```J
>   load 'debug'
>not found: /nix/store/pwrzpvk8gh4np2pd26g0lrwrniz152kc-j-901/share/j/addons/ide/qt/debugs.ijs
>|file name error: script
>|       0!:0 y[4!:55<'y'
>```
>I'm not sure what's going on here, but I'd love to know if there's a fix, thanks.
>@7c6f434c @Synthetica9

Hmmm, apparently using anything Qt from J requires also building the stuff from qtide repository in addition to just J (which is built as console-only now)
