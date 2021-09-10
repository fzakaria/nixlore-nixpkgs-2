From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Fri, 10 Sep 2021 11:04:53 +0000
Message-ID: <137038.c916820251@nixpkgs.nixlore.dev>
In-Reply-To: <137038@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#issuecomment-916820251
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Still uncertain whether we need to be shipping 16M of image files in this package (see `lib/python3.8/site-packages/skimage/data`)
> > Though, of course, I always applaud efforts at enabling tests.
> 
> Could the image files just be removed in `postCheck`?

Not really, these images are a part of wheel and get installed into nix store. Don't think we can (or should) modify data there after install.
