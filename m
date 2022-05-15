From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify fails during start
Date: Sun, 15 May 2022 13:51:30 +0000
Message-ID: <137349.c1126946506@nixpkgs.nixlore.dev>
In-Reply-To: <137349@nixpkgs.nixlore.dev>
References: <137349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137349#issuecomment-1126946506
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > But would you mind checking if the issue persists with #136374? :)
> > 
> > 
> > I get the following (the same error as before):
> > ```
> > /nix/store/n11r3qvrwrj570rwgf4x5b4d6pdd651w-spotify-1.1.67.586.gbb5ef64e/bin/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/n11r3qvrwrj570rwgf4x5b4d6pdd651w-spotify-1.1.67.586.gbb5ef64e/bin/.spotify-wrapped)
> > /nix/store/xyj57c3mpvl0hhdsf1im490axwmcig3i-spotify-unwrapped-1.1.67.586.gbb5ef64e/share/spotify/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/xyj57c3mpvl0hhdsf1im490axwmcig3i-spotify-unwrapped-1.1.67.586.gbb5ef64e/share/spotify/.spotify-wrapped)
> > /nix/store/xyj57c3mpvl0hhdsf1im490axwmcig3i-spotify-unwrapped-1.1.67.586.gbb5ef64e/share/spotify/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/xyj57c3mpvl0hhdsf1im490axwmcig3i-spotify-unwrapped-1.1.67.586.gbb5ef64e/share/spotify/.spotify-wrapped)
> > [0912/214138.257444:FATAL:gpu_data_manager_impl_private.cc(415)] GPU process isn't usable. Goodbye.
> > zsh: trace trap (core dumped)  result/bin/spotify
> > ```
> 
> Same issue here, haven't been able to access this for days now, but I haven't encountered any errors like that on Mint 20.2

Try calling it with `--no-sandbox` it happens with some electron apps.
