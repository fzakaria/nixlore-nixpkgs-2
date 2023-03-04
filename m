From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: Install shell completion files
Date: Sat, 04 Mar 2023 22:56:20 +0000
Message-ID: <219533.c1454913554@nixpkgs.nixlore.dev>
In-Reply-To: <219533@nixpkgs.nixlore.dev>
References: <219533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219533#issuecomment-1454913554
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does sourcing completion.zsh result in working completion of options in zsh?

Good question! I innocently thought that installing it will provide tab completion for the `fzf` command, but it doesn't! It only provides a `fzf-complete` function that doesn't do anything. Even with zsh upstream is very messy.. 

Perhaps it would have been nice to treat fish's shell files the same as bash and zsh, but I don't even use fish so I barely have the motivation / need to do it. Hence I'll close this.

Thanks for the quick responses!
