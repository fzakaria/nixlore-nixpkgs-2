From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl as default instead of glibc
Date: Fri, 12 Jun 2020 18:59:14 +0000
Message-ID: <90147.c643435380@nixpkgs.nixlore.dev>
In-Reply-To: <90147@nixpkgs.nixlore.dev>
References: <90147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90147#issuecomment-643435380
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having tried to use `pkgsStatic` for the Mobile NixOS stage-1, as @vcunat said, systemd won't play ball, and we need a *bunch* of work still to make a large proportion of Nixpkgs work. A bunch of trivial-enough things didn't work, some was fixed, some was worked around with alternatives. In the end I decided to go with glibc.

Though, with that said, I'm not opposed to the idea, but as a default, I'm not sure when and if it'll happen. It'd need many person-hours to get there.
