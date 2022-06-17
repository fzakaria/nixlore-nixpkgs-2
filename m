From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: the old sdl 1.2.15 needs updating to 1.2.16
Date: Fri, 17 Jun 2022 14:15:03 +0000
Message-ID: <177997.c1158915482@nixpkgs.nixlore.dev>
In-Reply-To: <177997@nixpkgs.nixlore.dev>
References: <177997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177997#issuecomment-1158915482
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch. We also now have `SDL_compat` which enables SDL1 applications to build and run against SDL2. If you're messing around with SDL1 applications, would you mind trying to see if we can get them going using SDL_compat instead?
