From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Fri, 26 May 2023 16:22:33 +0000
Message-ID: <231548.c1564632903@nixpkgs.nixlore.dev>
In-Reply-To: <231548@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#issuecomment-1564632903
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 231548` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 6 packages failed to build:
> 
>     * python310Packages.pywick
> 
>     * python310Packages.pywick.dist
> 
>     * python311Packages.hickle
> 
>     * python311Packages.hickle.dist
> 
>     * python311Packages.qcodes-loop
> 
>     * python311Packages.qcodes-loop.dist
> 
> 
> 28 packages built:

The python 3.11 related issue is fixed now. I don't see `pywick` being related to the PR (it is marked broken from before), all others are good now.
