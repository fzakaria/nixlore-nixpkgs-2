From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Wed, 21 Oct 2020 15:36:06 +0000
Message-ID: <101186.c713665060@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-713665060
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a minimal config.nix, which builds and runs fine without ``nixpkgs=$NIXPKGS
``. Except for the broken qutebrowser of course.

When I try to build it with the previous version of mesa, it still triggers a massive build.
I don't think this build will ever finish on my Intel i5-2520M with 8GB of RAM.

Any ideas?
