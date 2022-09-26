From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zsh wrong behaviour of some keys
Date: Mon, 26 Sep 2022 14:10:24 +0000
Message-ID: <191389.c1258100810@nixpkgs.nixlore.dev>
In-Reply-To: <191389@nixpkgs.nixlore.dev>
References: <191389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191389#issuecomment-1258100810
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd venture a guess that the problem lies in setting correct `$TERM` and providing proper bindings via something like
```
bindkey '^[[4~'   end-of-line
```
in your `.zshrc`...
