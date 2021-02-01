From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Mon, 01 Feb 2021 16:00:45 +0000
Message-ID: <111330.c770962678@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-770962678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda I think that Qt error typically happens when the QT_PLUGIN_PATH hasn't been set so Qt can find the appropriate backend module (i.e., xcb in the X11 backend).
> 
> Typically this is caused by using `stdenv.mkDerivation` instead of `mkDerivation`. The later is brought into scope with the `libsForQtX.callPackage` call and includes an automatic wrapping system. See [the Qt section of the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#qt-default-nix-co-2) for details.

I'm not saying that `keyfinder` can't be fixed. But since it's been probably been broken for quite a while I see no harm in removing it from nixpkgs.
