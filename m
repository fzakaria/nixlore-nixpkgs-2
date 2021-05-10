From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Mon, 10 May 2021 02:44:57 +0000
Message-ID: <121648.c836090395@nixpkgs.nixlore.dev>
In-Reply-To: <121648@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#issuecomment-836090395
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well…

> The use of a sandbox requires that Nix is run as root (so you should use the “build users” feature to perform the actual builds under different users than root).

So yes, it seems I've been building stuff without a sandbox while thinking otherwise. I'll turn it into a multi-user install so I can get the tests fixed and avoid this happening in the future.
