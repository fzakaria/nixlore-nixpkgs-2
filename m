From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Wed, 20 Oct 2021 03:15:24 +0000
Message-ID: <141400.c947284983@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#issuecomment-947284983
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me some time to find this, I am a little late to the party.
I do agree that having it merged with resholve sounds nice.

Regarding the shopts flags, there are a couple that could be interesting ([ref](https://www.gnu.org/software/bash/manual/html_node/The-Shopt-Builtin.html)
- inherit_errexit (which just landed on stdenv)
- failglob (which I think is what people want in most cases).

Regarding the interpreter. Osh can bring a couple of nice things (proper dictionaries, and more shopts that just make sense without changing bash's syntax. This could be a nice testing ground for it).

I do agree that this will badly need documentation though. Even if this is documented, I'm not sure how discoverable it will be. Happy to work on this front once some package migrations are done (just to have examples).

Should be just add a `shopt` argument to the resholve functions and have it with `sane` defaults ?
