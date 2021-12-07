From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libSDL2 does not ship SDL2 `.a` files when built
Date: Tue, 07 Dec 2021 16:51:51 +0000
Message-ID: <146759.c988101722@nixpkgs.nixlore.dev>
In-Reply-To: <146759@nixpkgs.nixlore.dev>
References: <146759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146759#issuecomment-988101722
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue as well when trying to package [this Blake Stone source port](https://github.com/bibendovsky/bstone), which explicitly tries to find `libSDL2main.a`. Took me a while to figure out what was going on. @peperunas' fix does help, for now at least.
