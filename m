From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volctl: 0.6.3 -> 0.8.0
Date: Sat, 03 Oct 2020 22:30:43 +0000
Message-ID: <99410.c703172541@nixpkgs.nixlore.dev>
In-Reply-To: <99410@nixpkgs.nixlore.dev>
References: <99410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99410#issuecomment-703172541
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also explicitly use `python3Packages`, as it is not compatible with Pyton 2 anymore.
> 
> Sorry, I don't know how to do that, this is my first nix package contribution

Just replace `pythonPackages` with `python3Packages`.
