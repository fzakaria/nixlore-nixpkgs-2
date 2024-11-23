From: "cipharius" <cipharius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add services.fossil
Date: Sat, 23 Nov 2024 16:33:15 +0000
Message-ID: <102220.c2495532173@nixpkgs.nixlore.dev>
In-Reply-To: <102220@nixpkgs.nixlore.dev>
References: <102220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102220#issuecomment-2495532173
X-GitHub-Login: cipharius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got stumped by lacking fossil service, so I ended up throwing together initial version of such module.

I won't have time/will to get it into nixpkgs, so feel free to copy or get it upstreamed.
https://github.com/cipharius/systems/blob/262dfc835119654a7f0a1b1ff84d45ee5bfc5a9e/presets/server/fossil/fossil.nix

Personally I'm using it in SCGI mode hidden behind nginx.
