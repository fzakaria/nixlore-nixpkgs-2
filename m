From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urxvt derivation sets TERMINFO incorrectly
Date: Fri, 01 Oct 2021 18:48:44 +0000
Message-ID: <140171.c932471874@nixpkgs.nixlore.dev>
In-Reply-To: <140171@nixpkgs.nixlore.dev>
References: <140171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140171#issuecomment-932471874
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only options off by default that we don't enable in Nixpkgs are
```
--enable-assert (default: off)
--enable-smart-resize (default: off)
```
The first is only useful when developing urxvt, the description for
the second says:

> Add smart growth/shrink behaviour when resizing. This should keep
> the window corner which is closest to a corner of the screen in a
> fixed position.

I'm not sure how useful this is because I use a tiling WM.
Anyway, the option is off even in Arch Linux due to a [bug](https://bugs.archlinux.org/task/34807).
