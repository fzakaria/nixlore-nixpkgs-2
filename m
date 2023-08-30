From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: Add docs
Date: Wed, 30 Aug 2023 15:15:09 +0000
Message-ID: <251894.c1699374558@nixpkgs.nixlore.dev>
In-Reply-To: <251894@nixpkgs.nixlore.dev>
References: <251894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251894#issuecomment-1699374558
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, zinit internally copies `${ZINIT[BIN_DIR]}/doc/zinit.1` to `${ZINIT[MAN_DIR]}/man1/zinit.1`.

When I tried to load `zinit.zsh`, I got this error:

```
cp: cannot stat '/home/sei40kr/.cache/nixpkgs-review/pr-251894/results/zinit/share/zinit/./doc/zinit.1': No such file or directory
```

I had already written a patch in my dotfiles to deal with this problem:
https://github.com/sei40kr/dotfiles/blob/master/overlays/zinit/no-doc-copy.patch
