From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 20:55:15 +0000
Message-ID: <112595.c777029370@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-777029370
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the whole `tarballDir` might be implemented in C++ as `builtins.tarballDir`
> 
> I guess you could do that. But then you would need your server to serve files from inside that tarball?

No, why?
`fetchurl`'ed tarballs are unpacked on `unpackPhase`, `fetchgit`'ed are copied.
