From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skytemple-dtef: 1.1.3 -> 1.1.4
Date: Sun, 20 Jun 2021 16:12:15 +0000
Message-ID: <126649.c864577196@nixpkgs.nixlore.dev>
In-Reply-To: <126649@nixpkgs.nixlore.dev>
References: <126649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126649#issuecomment-864577196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FWIW `skytemple-rust` could probably be fixed for macos by simply adding
> > ```
> >   ++ lib.optionals stdenv.isDarwin [ libiconv ]
> > ```
> >   
> > to the `buildInputs`.
> 
> That seems reasonable, agreed, however I don't use macOS myself so I wouldn't be able to test such a change, and it's not directly related to this pull request.

risicle can test it and adding it won't hurt.
