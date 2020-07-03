From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] Unbreak zconfig and zodb
Date: Fri, 03 Jul 2020 09:20:33 +0000
Message-ID: <91099.c653446104@nixpkgs.nixlore.dev>
In-Reply-To: <91099@nixpkgs.nixlore.dev>
References: <91099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91099#issuecomment-653446104
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix-build -A pythonPackages.zodb
> error: manuel-1.10.1 not supported for interpreter python2.7
> (use '--show-trace' to show detailed location information)
> ```
> 
> Okay, so I guess I should explicitly disable `zodb` too?

It is not strictly required if the dependencies are already disabled for python2 IMHO.
