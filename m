From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: rename & expose builders
Date: Fri, 28 Apr 2023 00:52:44 +0000
Message-ID: <228467.c1526827489@nixpkgs.nixlore.dev>
In-Reply-To: <228467@nixpkgs.nixlore.dev>
References: <228467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228467#issuecomment-1526827489
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not even sure we need two functions. What do you think? EDIT: changed my mind.
> 
> What about `mkFlutter` for the one with `dartHash` and `dartVersion` and mkCustomFlutter for the more general one? Or just not exposing the first here altogether, since it is only used here.

I like `mkCustomFlutter`. I think we should expose it in case someone wants to use their own fork.
