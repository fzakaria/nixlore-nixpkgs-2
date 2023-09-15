From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: install completions
Date: Fri, 15 Sep 2023 13:46:37 +0000
Message-ID: <254162.r1628994923@nixpkgs.nixlore.dev>
In-Reply-To: <254162@nixpkgs.nixlore.dev>
References: <254162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254162#pullrequestreview-1628994923
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```sh
$ nix shell --refresh github:ryanccn/nixpkgs/bun-completions#bun -c zsh
$ . $(dirname $(which bun))/../share/zsh/site-functions/_bun
$ bun install --ver<tab>
```
works!

Reviewed-by: cdmistman <cdmistman@users.noreply.github.com>
