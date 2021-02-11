From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] virtualbox: 6.1.16 -> 6.1.18
Date: Thu, 11 Feb 2021 15:00:49 +0000
Message-ID: <112744.c777541043@nixpkgs.nixlore.dev>
In-Reply-To: <112744@nixpkgs.nixlore.dev>
References: <112744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112744#issuecomment-777541043
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @jfroche Can you also cherry pick [5e56f17](https://github.com/NixOS/nixpkgs/commit/5e56f17907262ba681754c4f527f552515cc0f16) to unbreak VirtualBox on Linux 5.10. I've tested that this works (compiled and running VBox on 5.10 right now).
> 
> Cherry picked your commit but I am wondering now if we should instead revert [4e5e460](https://github.com/NixOS/nixpkgs/commit/4e5e46061e5ea38beb08446ee0779e6fc7b16fe7) ?

I've seen it. It also marks other packages as broken. I only wanted to unbreak the VBox changes.
