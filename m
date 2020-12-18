From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: init at 2.1.0
Date: Fri, 18 Dec 2020 14:12:03 +0000
Message-ID: <106993.c748104532@nixpkgs.nixlore.dev>
In-Reply-To: <106993@nixpkgs.nixlore.dev>
References: <106993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106993#issuecomment-748104532
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mcbeth@github.com writes:
> This worked on my ubuntu+nixpkgs and my NixOS machine. It probably
> should go into the maintainer's thought queue to support the QR code
> stuff (I'll never need it, but it is an advertised part of the code
> base) in the future.

I just wanted to have something simple for now without supporting every
possible build option. I wasn't sure what the QR stuff was about.

@xaverdh@github.com writes:
> Really interesting project!
> Should this be split into a `dev` output for the library part and
> `bin` for the binaries maybe?

I think `out` and `dev` makes sense, since it looks like bin requires
some additional data from `share`. I'll push this in v2.

Cheers,
Will
