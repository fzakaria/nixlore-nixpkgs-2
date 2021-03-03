From: "snoord" <snoord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-docs: 0.9.1 -> 0.11.2
Date: Wed, 03 Mar 2021 01:51:33 +0000
Message-ID: <114803.c789363208@nixpkgs.nixlore.dev>
In-Reply-To: <114803@nixpkgs.nixlore.dev>
References: <114803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114803#issuecomment-789363208
X-GitHub-Login: snoord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A deps.nix file (generated from vgo2nix) has also been added for use
> > with the goDeps argument of buildGoPackage, as terraform-docs would not
> > build without it.
> 
> Can we use buildGoModule instead?

This didn't even occur to me tbh, I'm sure it's possible. I'll give it a go :)
