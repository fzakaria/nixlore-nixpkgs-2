From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty terminfo
Date: Thu, 14 Sep 2023 15:04:21 +0000
Message-ID: <255121.c1719634346@nixpkgs.nixlore.dev>
In-Reply-To: <255121@nixpkgs.nixlore.dev>
References: <255121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255121#issuecomment-1719634346
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kitty package in nixpkgs comes with the terminfo, but you need to configure your terminal to read them.

```
─❯ ls /nix/store/2grb5kjvjj405y1qmzmxjvz20vb5fpkk-kitty-0.29.2/lib/kitty/terminfo/
 kitty.termcap   kitty.terminfo   x
```
