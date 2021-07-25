From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty has a blank title
Date: Sun, 25 Jul 2021 04:51:24 +0000
Message-ID: <131380.c886146493@nixpkgs.nixlore.dev>
In-Reply-To: <131380@nixpkgs.nixlore.dev>
References: <131380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131380#issuecomment-886146493
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also works for me.

Does this version works?

```console
$ nix-store -r /nix/store/rkp5f6krr8zmgip97cqvz7ihvkygjafl-alacritty-0.8.0/bin/alacritty 
$ /nix/store/rkp5f6krr8zmgip97cqvz7ihvkygjafl-alacritty-0.8.0/bin/alacritty --title "Foobar"
```
