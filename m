From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 03:39:02 +0000
Message-ID: <224008.c1491243236@nixpkgs.nixlore.dev>
In-Reply-To: <224008@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#issuecomment-1491243236
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zsh still doesn't work for me, it is in fpath but it doesn't work.
> 
> Sourcing the file seems to work and matches with how it works in terraform, writing to zshrc.
> 
> Not sure if we're going to be able to get it to work as a normal, installed completion.
> 
> I don't want to merge something that doesn't work so maybe just have bash completion and drop the rest?

Fish weirdly works even without this update. ZSH needs some initialization before that `complete` command, and I don't have the deep understanding required to debug this (my daily driver is Bash).

That seems like the right thing to do, atm.
