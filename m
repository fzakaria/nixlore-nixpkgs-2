From: "nekronos" <nekronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilator: 4.210 -> 4.218
Date: Fri, 28 Jan 2022 22:32:56 +0000
Message-ID: <157122.c1024704954@nixpkgs.nixlore.dev>
In-Reply-To: <157122@nixpkgs.nixlore.dev>
References: <157122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157122#issuecomment-1024704954
X-GitHub-Login: nekronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @SuperSandro2000 the package does not build with this change [71cbfd1](https://github.com/NixOS/nixpkgs/commit/71cbfd1a727fc77d6665ab8c753ec0b510308b6e)
> 
> I need some more details than that to help you.

Looked into this in more detail. `autoconf` is not run automatically, so I have changed the code to run `autoconf` as a `preConfigurePhase`. Otherwise the correct configure and make calls happens automatically as you said and the package builds 👍🏻
