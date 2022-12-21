From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.composer: 2.4.4 -> 2.5.0
Date: Wed, 21 Dec 2022 10:01:27 +0000
Message-ID: <207082.c1361104513@nixpkgs.nixlore.dev>
In-Reply-To: <207082@nixpkgs.nixlore.dev>
References: <207082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207082#issuecomment-1361104513
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Release notes: https://github.com/composer/composer/releases/tag/2.5.0
> 
> They do warn about backward compatibility breaks and no security related things so we shouldn't backport.

Up to you to decide, but here's my point of view... 

I think we should backport... and we shouldn't ask ourselves if we have to backport or not since Composer is working with older versions of PHP.

It seems that this new version is more consistent with upgrades, see: https://twitter.com/nicolasgrekas/status/1605494449475158018
