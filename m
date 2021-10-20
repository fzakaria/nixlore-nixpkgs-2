From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.howdoi: 2.0.17 -> 2.0.19
Date: Wed, 20 Oct 2021 09:16:05 +0000
Message-ID: <142238.c947480634@nixpkgs.nixlore.dev>
In-Reply-To: <142238@nixpkgs.nixlore.dev>
References: <142238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142238#issuecomment-947480634
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny thing.
`/nix/store/iszfii8y5d4q0sfby6v289yr7m0r2a97-python3.9-howdoi-2.0.19/bin/howdoi use howdoi`
works. (local build on top of f00a3308d124f7d91f968437b50863932115e0d0)

But:
```
[nix-shell:~/.cache/nixpkgs-review/pr-142238-2]$ which howdoi 
/nix/store/38h7vzv06mlriy5sfm03qf7cb45dc4jp-python3.8-howdoi-2.0.19/bin/howdoi
```
which leads to the error above.
