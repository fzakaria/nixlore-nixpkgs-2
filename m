From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 30 Jan 2022 18:51:14 +0000
Message-ID: <102547.c1025205816@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1025205816
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was able to find a workaround for this while I believe giving up 32Bit support:
> > ```
> > pcm_type.pipewire {
> >   lib /nix/store/iyahs9mbnbpwqbmwbgwf8vyaa1a6clfa-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_pcm_pipewire.so ;
> > }
> > ctl_type.pipewire {
> >   lib /nix/store/iyahs9mbnbpwqbmwbgwf8vyaa1a6clfa-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_ctl_pipewire.so ;
> > }
> > ```
> 
> I'm facing this issue right now - where are you putting this? sound.extraConfig appears to be completely ignored - maybe I'm doing something dumb here?

If anyone still runs into this issue - there seems to be a PR that attempts to fix it, with more information - https://github.com/NixOS/nixpkgs/pull/157352
