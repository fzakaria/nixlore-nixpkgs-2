From: "wpcarro" <wpcarro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: prefer verbose output when NIX_DEBUG set
Date: Wed, 25 May 2022 19:22:04 +0000
Message-ID: <174557.c1137761986@nixpkgs.nixlore.dev>
In-Reply-To: <174557@nixpkgs.nixlore.dev>
References: <174557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174557#issuecomment-1137761986
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The -v flag causes vendor to print the names of vendored modules and packages
> > to standard error.
> 
> Doesn't this also spam the build log with lots of useless lines?

It's not spam when `go mod vendor` breaks imo :man_shrugging:
