From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Tue, 16 Jul 2024 17:27:16 +0000
Message-ID: <124963.c2231449735@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2231449735
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe instead packaging something like [Epic Asset Manager](https://github.com/AchetaGames/Epic-Asset-Manager) would be better. I heard the dev mention that with the new binary releases, they were planning on implementing direct downloads and version management in the app
> 
> Did this end up being the case? Is anyone successfully using UE5 on NixOS beyond just seeing if they can?

I got it to work somehow with a nix shell, but I don't see myself using it for production like this. It also seems like some features were not working well because not properly ported to linux and Vulkan on Nvidia GPUs for instance.
It seems it might work better on an Ubuntu based distro though.
If anyone has more news please share them.
