From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skytemple-dtef: 1.1.3 -> 1.1.4
Date: Sun, 20 Jun 2021 00:29:17 +0000
Message-ID: <126649.c864480772@nixpkgs.nixlore.dev>
In-Reply-To: <126649@nixpkgs.nixlore.dev>
References: <126649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126649#issuecomment-864480772
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FWIW `skytemple-rust` could probably be fixed for macos by simply adding
> > ```
> >   ++ lib.optionals stdenv.isDarwin [ libiconv ]
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > to the `buildInputs`.
> 
> That seems reasonable, agreed, however I don't use macOS myself so I wouldn't be able to test such a change, and it's not directly related to this pull request.

I'd be happy to test.
