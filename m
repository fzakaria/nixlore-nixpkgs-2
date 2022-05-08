From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sun, 08 May 2022 04:46:23 +0000
Message-ID: <171929.c1120349430@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120349430
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Besides, what's the point of having a compile-time option in that case?
 
> To make it a preference that is still user-overridable without having to recompile.

I think we're in violent agreement here: DRM is no longer a compile-time choice for firefox.

Therefore, it makes no sense for nixpkgs to have a compile-time option for this functionality -- especially because the option now does nothing (like [the goggles](https://github.com/NixOS/nixpkgs/pull/171929#issue-1228571106)).

> This is all about user choice!

::rolls eyes::
