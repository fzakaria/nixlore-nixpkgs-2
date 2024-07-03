From: "hallowatcher" <hallowatcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Wed, 03 Jul 2024 19:31:58 +0000
Message-ID: <195512.c2207043210@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-2207043210
X-GitHub-Login: hallowatcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was also faced with this Krisp issue, as well as the issue where it's not possible to stream a window with audio on my NixOS system. For the audio problem, I saw there was a different build for discord, [discord-screenaudio](https://github.com/maltejur/discord-screenaudio). And for the Krisp problem, I found this thread with the python script solution.
> > However, I found no nice way of combining the two, until I read through the discord-screenaudio alternatives and found [Vesktop](https://github.com/Vencord/Vesktop). I also saw that it was already part of nixpkgs [here](https://mynixos.com/nixpkgs/package/vesktop).
> > So my solution to both problems was:
> > ```
> > {
> >   home.packages = with pkgs; [ vesktop ];
> > }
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
> > Now I can stream with audio, and Krisp is working nicely :) Keep in mind this might be against TOS, but Discord is not likely to ban you (read the disclaimers).
> 
> Want to add to this as well, it seems like Vesktop has "krisp" now, but it doesn't work, at all. :)

Yep, it's not working anymore.
