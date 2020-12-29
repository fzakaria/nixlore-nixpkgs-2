From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 00:49:34 +0000
Message-ID: <107768.c751908469@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751908469
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > 1. The zip contains weird directory names, which are probably not allowed on APFS:
> > ```
> 
> 
> They are allowed, but it will cause the sha to be different.

Nevermind, I was probably thinking of HFS+. Disregard anything I say regarding macOS
