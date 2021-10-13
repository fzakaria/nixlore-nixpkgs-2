From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Wed, 13 Oct 2021 21:20:56 +0000
Message-ID: <141400.c942730378@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#issuecomment-942730378
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh, very interesting, I did not know about resholve. I can try modifying the approach here so that it uses resholve instead of meddling with the PATH?
> 
> I wouldn't mind that either, but at that point it'd be very similar if not nearly identical to @abathur's aforementioned aditions, in which case you may as well just add a shellcheck phase to those instead of making an entirely separate function thinking

There's also the `set -o`'s at the beginning. If @abathur is comfortable with it, I _would_ prefer to just modify his functions to use shellcheck and have the `set`s by default.
