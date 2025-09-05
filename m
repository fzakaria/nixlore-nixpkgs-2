From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Fri, 05 Sep 2025 15:48:46 +0000
Message-ID: <153426.c3258847311@nixpkgs.nixlore.dev>
In-Reply-To: <153426@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#issuecomment-3258847311
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A comment introduced here states
> 
> > ```
> > Enable either system or user units.  Note that for pipewire-pulse there
> > are only user units, which work in both cases.
> > ```
> 
> these work as a user, e.g. `nix-shell -p pulseaudio --command pactl info` accesses the user-`pipewire-pulse.socket` and spawns pipewire-pulse.service…
> 
> however a system service (e.g. spotifyd) trying to use pulseaudio just doesn't do anything. How would one configure that?

For future reference, pipewire-pulse is now supported system-wide: https://github.com/NixOS/nixpkgs/pull/389565
