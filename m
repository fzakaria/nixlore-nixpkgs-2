From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 03:17:01 +0000
Message-ID: <224008.c1491232775@nixpkgs.nixlore.dev>
In-Reply-To: <224008@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#issuecomment-1491232775
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zsh still doesn't work for me, it is in fpath but it doesn't work.

Sourcing the file seems to work and matches with how it works in terraform, writing to zshrc.

Not sure if we're going to be able to get it to work as a normal, installed completion.

I don't want to merge something that doesn't work so maybe just have bash completion and drop the rest?
