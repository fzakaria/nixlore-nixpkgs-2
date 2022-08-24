From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc-cli: fix `installPhase`
Date: Wed, 24 Aug 2022 06:41:13 +0000
Message-ID: <183398.c1225267225@nixpkgs.nixlore.dev>
In-Reply-To: <183398@nixpkgs.nixlore.dev>
References: <183398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183398#issuecomment-1225267225
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still missing some dependencies I guess
```
[nix-shell:~/.cache/nixpkgs-review/pr-183398]$ ./results/hedgedoc-cli/bin/codimd 
/nix/store/qab58gqpia9lf082zkz4dy1wr32h3vpb-hedgedoc-cli-1.0/bin/.codimd-wrapped: line 374: $1: unbound variable

[nix-shell:~/.cache/nixpkgs-review/pr-183398]$ ./results/hedgedoc-cli/bin/hedgedoc-cli 
/nix/store/qab58gqpia9lf082zkz4dy1wr32h3vpb-hedgedoc-cli-1.0/bin/.codimd-wrapped: line 374: $1: unbound variable
```
