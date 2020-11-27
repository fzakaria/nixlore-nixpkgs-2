From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uqm: fix build
Date: Fri, 27 Nov 2020 13:33:54 +0000
Message-ID: <97919.c734837431@nixpkgs.nixlore.dev>
In-Reply-To: <97919@nixpkgs.nixlore.dev>
References: <97919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97919#issuecomment-734837431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > uqm uses SDL_image to load the images and apparently SDL_image [locates the appropriate libraries dynamically](https://www.libsdl.org/projects/SDL_image/release-1.2.html). uqm build never refers to libpng directly.
> 
> So if that's the case, then we ideally should fix `SDL_image` instead (Cc: @lovek323 who's the maintainer).

@aszlig Can you do that instead of adding the missing dependency to here?
