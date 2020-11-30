From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.dvisvgm: texlive 2.8.1 -> upstream 2.11
Date: Mon, 30 Nov 2020 22:49:50 +0000
Message-ID: <105490.c736102661@nixpkgs.nixlore.dev>
In-Reply-To: <105490@nixpkgs.nixlore.dev>
References: <105490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105490#issuecomment-736102661
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh I thought you could use it the way you describe in https://github.com/NixOS/nixpkgs/issues/104847#issuecomment-733445591 and see if it produces broken svg. I don't know how you use nixpkgs, but perhaps you could use
```
nix-shell -p texlive.bin.dvisvgm -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/9ef277209a5c7151da308244bbabc50b80864453.tar.gz
```
to get dvisvgm from this PR in a new shell environment.
