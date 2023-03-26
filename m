From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sun, 26 Mar 2023 18:12:05 +0000
Message-ID: <223085.c1484176274@nixpkgs.nixlore.dev>
In-Reply-To: <223085@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#issuecomment-1484176274
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Someday, I wish we will have a NixOS test for this feature :P.
> 
> I guess it won't be easy. It is necessary to generate a cache, check whether the data is stored in the cache, etc.

Just asserting that the cache is being written on the disk is already something that tells that NGINX is doing work relative to the cache.
Of course, verifying it does serve the cache is another thing, but it's all about incremental tests. :)
