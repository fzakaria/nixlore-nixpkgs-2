From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Sun, 05 Jun 2022 13:46:14 +0000
Message-ID: <176331.c1146807805@nixpkgs.nixlore.dev>
In-Reply-To: <176331@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#issuecomment-1146807805
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ` results/anime-downloader/bin/anime gui` doesn't start but taht wouldnt be blocking.
> > I've first tried
> > ```
> > results/anime-downloader/bin/anime watch -n
> > anime: anime-downloader 5.0.9
> > Enter a anime name or url: spy family
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > which blocked then I've tried the example from the tutorial [anime-downlader.readthedocs.io/en/latest/usage/watch.html#anime-watch-new](https://anime-downlader.readthedocs.io/en/latest/usage/watch.html#anime-watch-new) but for me it looks stuck again
> > ```
> > results/anime-downloader/bin/anime watch 'code geass' -n
> > anime: anime-downloader 5.0.9
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > I wonder if it's due to packaging or a bug in the program ?
> 
> anime-downloader defaults to t-e-n-s-h-i.m-o-e, which is blocked by some ISPs. Switch to another provider instead by editing [`~/.config/anime-downloader/config.json`](https://anime-downlader.readthedocs.io/en/latest/usage/config.html#config-json).
> 
> anime-downloader latest release is [5.0.14](https://github.com/anime-dl/anime-downloader/releases/tag/5.0.14), so it may have some fixes for `anime gui`. I'm using the latest git version and have no problem using it.

Should we switch this package **src** from `fetchPypi` to `fetchFromGitHub` so it can get the latest release?
