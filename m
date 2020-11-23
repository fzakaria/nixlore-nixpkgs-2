From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 18:53:09 +0000
Message-ID: <104694.c732357399@nixpkgs.nixlore.dev>
In-Reply-To: <104694@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-732357399
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think you want pkg-config, not pkgconfig in nativeBuildInputs?)
> 
> pkgconfig is an alias of pkg-config and the later is preferred.

I think one of the reasons for that is there's a separate Python module called "pkgconfig" which, err, does something different (so in the python-modules directory you end up with that instead, which doesn't work)
