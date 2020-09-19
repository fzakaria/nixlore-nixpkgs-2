From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uqm: fix build
Date: Sat, 19 Sep 2020 10:13:46 +0000
Message-ID: <97919.c695194740@nixpkgs.nixlore.dev>
In-Reply-To: <97919@nixpkgs.nixlore.dev>
References: <97919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97919#issuecomment-695194740
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> uqm uses SDL_image to load the images and apparently SDL_image [locates the appropriate libraries dynamically](https://www.libsdl.org/projects/SDL_image/release-1.2.html). uqm build never refers to libpng directly.

So if that's the case, then we ideally should fix `SDL_image` instead (Cc: @lovek323 who's the maintainer).
