From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 28 Jan 2022 09:50:22 +0000
Message-ID: <102547.c1024052231@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1024052231
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to find a workaround for this while I believe giving up 32Bit support:
> 
> ```
> pcm_type.pipewire {
>   lib /nix/store/iyahs9mbnbpwqbmwbgwf8vyaa1a6clfa-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_pcm_pipewire.so ;
> }
> ctl_type.pipewire {
>   lib /nix/store/iyahs9mbnbpwqbmwbgwf8vyaa1a6clfa-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_ctl_pipewire.so ;
> }
> ```

I'm facing this issue right now - where are you putting this? sound.extraConfig appears to be completely ignored - maybe I'm doing something dumb here?
