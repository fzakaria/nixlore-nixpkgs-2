From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: init at 97.0-2
Date: Mon, 20 Dec 2021 20:44:31 +0000
Message-ID: <151439.c998256430@nixpkgs.nixlore.dev>
In-Reply-To: <151439@nixpkgs.nixlore.dev>
References: <151439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151439#issuecomment-998256430
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Yeah, we could make a `librewolf-bin` from the upstream AppImage in some future work.
> > 
> > 
> > Appimages don't work very well, when having only pipewire (with all emulation enabled) the audio does not work, they also tend to crash sometimes when opening file pickers. Maybe we can use a different binary that isn't an appimage?
> 
> For binary packages, we're limited to what upstream provides. That looks like AppImage, Flatpak, and distro-specific packages.
