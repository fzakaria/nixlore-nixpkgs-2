From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Fightcade
Date: Sun, 03 Nov 2024 16:31:46 +0000
Message-ID: <253698.c2453487659@nixpkgs.nixlore.dev>
In-Reply-To: <253698@nixpkgs.nixlore.dev>
References: <253698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253698#issuecomment-2453487659
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pluiedev What of someone were to maintain a copy of the tarball?
> 
> Create an empty GitHub repo and post a copy of the latest Fightcade in Releases, so older versions could be referenced for hashing?

There's no evidence that Fightcade is unfree redistributable, so no. As far as I'm concerned, you're only supposed to download it from their official website (or from Flathub).

However, it seems that [the](https://github.com/fightcadeorg/fightcade-fbneo) [actual](https://github.com/fightcadeorg/fightcade-snes9x) [emulators](https://github.com/blueminder/flycast-dojo) that they're using are open-source (~~I mean, they have to, as they are forks of FOSS software~~ actually no, it's *complicated*); it might then be useful to package these emulators, then? There's no way that the frontend and the backend are ever going to be FOSS though.
