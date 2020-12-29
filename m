From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Tue, 29 Dec 2020 12:11:00 +0000
Message-ID: <90282.c752053999@nixpkgs.nixlore.dev>
In-Reply-To: <90282@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#issuecomment-752053999
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way: can you tell me why the GLX build is optional? For many people the glx variant works better than the SDL variant. Shouldn't we just build both by default?

Both get build by Hydra and are available in the binary cache. You can choose between glx and sdl by installing the xonotic-sdl or xonotic-glx package. This will install the respective variant as `xonotic` in your `$PATH`. You can also install both variants by adding `xonotic-sdl` _and_ `xonotic-glx` to your packages, one of them with `hiPrio`.

I don't want the glx variant even installed because I am running wayland and I have no use for it. I hate it when there are multiple desktop items for one program and I need to choose the correct one every time I launch it.
